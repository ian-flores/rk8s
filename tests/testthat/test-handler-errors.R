# A handler that errors part-way through a batch of watch events must not
# make the rest of the batch disappear: the watch has already read past it.

# Watch connection 1 sends ADDED b and ADDED c in one chunk; later
# connections end at once. The list is empty at resourceVersion 10.
two_event_app <- function() {
  app <- webfakes::new_app()
  app$locals$n <- 0L
  app$get("/api/v1/namespaces/default/pods", function(req, res) {
    res$set_status(200L)
    res$set_type("application/json")
    ev <- function(nm, rv) as.character(jsonlite::toJSON(auto_unbox = TRUE,
      list(type = "ADDED", object = list(metadata = list(
        name = nm, namespace = "default", resourceVersion = rv)))))
    if (identical(req$query$watch, "true")) {
      req$app$locals$n <- req$app$locals$n + 1L
      if (req$app$locals$n == 1L) {
        return(res$send(paste0(ev("b", "11"), "\n", ev("c", "12"), "\n")))
      }
      return(res$send(""))
    }
    res$send(as.character(jsonlite::toJSON(auto_unbox = TRUE, list(
      kind = "PodList", metadata = list(resourceVersion = "10"),
      items = list()))))
  })
  app
}

local_two_event_api <- function(.env = parent.frame()) {
  skip_if_not_installed("webfakes")
  proc <- webfakes::new_app_process(
    two_event_app(),
    opts = webfakes::server_opts(num_threads = 2, enable_keep_alive = FALSE))
  withr::defer(proc$stop(), envir = .env)
  ApiClient$new(Configuration$new(host = proc$url()))
}

test_that("an informer handler error does not lose the rest of the batch", {
  cl <- local_two_event_api()
  inf <- Informer$new(cl, "/api/v1/namespaces/default/pods")
  added <- character()
  fail_once <- TRUE
  inf$add_event_handler(on_add = function(obj) {
    nm <- obj$metadata$name
    if (nm == "b" && fail_once) {
      fail_once <<- FALSE
      stop("transient handler failure")
    }
    added <<- c(added, nm)
  })
  inf$start()
  withr::defer(inf$close())
  errors <- 0L
  for (i in 1:10) {
    tryCatch(inf$poll(0.2), error = function(e) errors <<- errors + 1L)
  }
  expect_equal(errors, 1L)
  expect_setequal(names(inf$list()), c("default/b", "default/c"))
  expect_equal(added, "c")
  expect_equal(inf$resource_version, "12")
})

test_that("Watch$stream resumes before the event whose callback failed", {
  cl <- local_two_event_api()
  w <- Watch$new()
  e <- tryCatch(
    w$stream(cl, "/api/v1/namespaces/default/pods", resource_version = "10",
             callback = function(type, obj) {
               if (obj$metadata$name == "c") stop("boom")
               TRUE
             }),
    error = function(e) e)
  expect_match(conditionMessage(e), "boom")
  # b was delivered, c was not: resuming from 11 replays c.
  expect_equal(w$resource_version, "11")
})
