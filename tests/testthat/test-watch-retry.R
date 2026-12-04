# Transient failures on a watch (API server restarting, overloaded or
# briefly unreachable) are retried with backoff instead of ending the watch,
# the informer or the manager.

# A fake API: discovery for pods, a list with one pod, and a watch whose
# connections are answered from a script: "end" (200, no events), "event"
# (one MODIFIED event, then end), or an HTTP status code. After the script
# runs out, connections end normally. Every request's query is recorded.
flaky_watch_app <- function(script) {
  app <- webfakes::new_app()
  app$locals$script <- script
  app$locals$n <- 0L
  app$locals$queries <- character()
  send_json <- function(res, x, status = 200L) {
    res$set_status(status)
    res$set_type("application/json")
    res$send(as.character(jsonlite::toJSON(x, auto_unbox = TRUE)))
  }
  app$get("/api/v1", function(req, res) {
    res$set_status(200L)
    res$set_type("application/json")
    res$send(as.character(jsonlite::toJSON(auto_unbox = TRUE, list(
      kind = "APIResourceList", groupVersion = "v1",
      resources = list(list(name = "pods", singularName = "pod",
                            namespaced = TRUE, kind = "Pod",
                            verbs = list("get", "list", "watch")))))))
  })
  app$get("/_queries", function(req, res) {
    res$set_status(200L)
    res$set_type("application/json")
    res$send(as.character(jsonlite::toJSON(req$app$locals$queries)))
  })
  app$get("/api/v1/namespaces/default/pods", function(req, res) {
    req$app$locals$queries <- c(req$app$locals$queries, req$query_string)
    res$set_type("application/json")
    if (!identical(req$query$watch, "true")) {
      res$set_status(200L)
      return(res$send(as.character(jsonlite::toJSON(auto_unbox = TRUE, list(
        kind = "PodList", apiVersion = "v1",
        metadata = list(resourceVersion = "10"),
        items = list(list(metadata = list(name = "a", namespace = "default",
                                          resourceVersion = "5"))))))))
    }
    n <- req$app$locals$n <- req$app$locals$n + 1L
    step <- if (n <= length(req$app$locals$script)) req$app$locals$script[[n]] else "end"
    if (identical(step, "end")) {
      res$set_status(200L)
      return(res$send(""))
    }
    if (identical(step, "event")) {
      res$set_status(200L)
      return(res$send(paste0(as.character(jsonlite::toJSON(auto_unbox = TRUE, list(
        type = "MODIFIED", object = list(metadata = list(
          name = "a", namespace = "default", resourceVersion = "11"))))), "\n")))
    }
    code <- as.integer(step)
    res$set_status(code)
    res$send(as.character(jsonlite::toJSON(auto_unbox = TRUE, list(
      kind = "Status", code = code, reason = "Transient",
      message = paste("transient", code)))))
  })
  app
}

local_flaky_api <- function(script, .env = parent.frame()) {
  skip_if_not_installed("webfakes")
  proc <- webfakes::new_app_process(
    flaky_watch_app(script),
    opts = webfakes::server_opts(num_threads = 2, enable_keep_alive = FALSE))
  withr::defer(proc$stop(), envir = .env)
  list(client = ApiClient$new(Configuration$new(host = proc$url())),
       queries = function() unlist(httr2::resp_body_json(httr2::req_perform(
         httr2::request(proc$url("/_queries"))))))
}

pods <- "/api/v1/namespaces/default/pods"

test_that("a watch retries 503 and 429 on reconnect and keeps delivering", {
  api <- local_flaky_api(list("end", "503", "429", "event"))
  w <- Watch$new()
  w$open(api$client, pods)
  withr::defer(w$close())
  got <- list()
  msgs <- character()
  deadline <- Sys.time() + 10
  withCallingHandlers(
    while (!length(got) && Sys.time() < deadline) got <- w$poll(0.2),
    message = function(m) {
      msgs <<- c(msgs, conditionMessage(m))
      invokeRestart("muffleMessage")
    })
  expect_match(msgs[1], "HTTP 503; reconnecting in .* \\(attempt 1\\)")
  expect_match(msgs[2], "HTTP 429; reconnecting in .* \\(attempt 2\\)")
  expect_equal(got[[1]]$type, "MODIFIED")
  expect_true(w$is_open())
})

test_that("a watch raises a classed error once retries run out", {
  api <- local_flaky_api(list("503", "503", "503"))
  w <- Watch$new()
  w$open(api$client, pods, max_retries = 1)
  e <- tryCatch(suppressMessages(repeat w$poll(0.2)), error = function(e) e)
  expect_s3_class(e, "rk8s_server_error")
  expect_false(w$is_open())

  # A 403 is not transient: raised at once.
  api2 <- local_flaky_api(list("403"))
  w2 <- Watch$new()
  w2$open(api2$client, pods)
  e2 <- tryCatch(repeat w2$poll(0.2), error = function(e) e)
  expect_s3_class(e2, "rk8s_forbidden")
})

test_that("an unreachable server gives rk8s_connection_error after retries", {
  w <- Watch$new()
  cl <- ApiClient$new(Configuration$new(host = closed_url()))
  w$open(cl, pods, max_retries = 2)
  e <- tryCatch(suppressMessages(repeat w$poll(0.2)), error = function(e) e)
  expect_s3_class(e, "rk8s_connection_error")
  expect_match(conditionMessage(e), "watch connection failed")
})

test_that("Manager$run() survives a transient watch failure", {
  api <- local_flaky_api(list("end", "503", "event"))
  k <- kube(client = api$client, namespace = "default")
  seen <- 0L
  mgr <- Manager$new(k)
  mgr$controller("pods", function(req) { seen <<- seen + 1L; NULL },
                 namespace = "default")
  expect_message(mgr$run(stop_seconds = 3), "HTTP 503")
  # the initial list, then the MODIFIED event after the retry
  expect_equal(seen, 2L)
})

test_that("informer watches ask for a 5-10 minute server timeout", {
  api <- local_flaky_api(list())
  inf <- Informer$new(api$client, pods)
  inf$start()
  withr::defer(inf$close())
  inf$poll(0.5)
  q <- grep("watch=true", api$queries(), value = TRUE)
  expect_length(q, 1L)
  secs <- as.integer(sub(".*timeoutSeconds=([0-9]+).*", "\\1", q))
  expect_gte(secs, 300L)
  expect_lte(secs, 600L)
})
