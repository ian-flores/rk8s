flaky_app <- function() {
  app <- webfakes::new_app()
  app$locals$hits <- list()
  hit <- function(req, key) {
    n <- (req$app$locals$hits[[key]] %||% 0L) + 1L
    req$app$locals$hits[[key]] <- n
    n
  }
  # 429 twice (Retry-After: 0), then OK.
  app$get("/throttled", function(req, res) {
    if (hit(req, "throttled") <= 2) {
      res$set_header("Retry-After", "0")
      return(res$set_status(429L)$send_json(list(code = 429L), auto_unbox = TRUE))
    }
    res$send_json(list(ok = TRUE), auto_unbox = TRUE)
  })
  # 503 once, then OK -- for both GET and POST.
  app$get("/flaky", function(req, res) {
    if (hit(req, "flaky-get") <= 1) {
      return(res$set_status(503L)$send_json(list(code = 503L), auto_unbox = TRUE))
    }
    res$send_json(list(ok = TRUE), auto_unbox = TRUE)
  })
  app$post("/flaky", function(req, res) {
    hit(req, "flaky-post")
    res$set_status(503L)$send_json(list(kind = "Status", code = 503L,
                                        message = "unavailable"), auto_unbox = TRUE)
  })
  app$post("/throttled-post", function(req, res) {
    if (hit(req, "throttled-post") <= 1) {
      res$set_header("Retry-After", "0")
      return(res$set_status(429L)$send_json(list(code = 429L), auto_unbox = TRUE))
    }
    res$send_json(list(created = TRUE), auto_unbox = TRUE)
  })
  app$get("/hits", function(req, res) res$send_json(req$app$locals$hits, auto_unbox = TRUE))
  app
}
environment(flaky_app) <- list2env(
  list(`%||%` = function(x, y) if (is.null(x)) y else x), parent = baseenv())

local_flaky <- function(.env = parent.frame()) {
  skip_if_not_installed("webfakes")
  web <- webfakes::local_app_process(flaky_app(), .local_envir = .env)
  base <- sub("/$", "", web$url())
  list(base = base,
       hits = function() httr2::resp_body_json(httr2::req_perform(
         httr2::request(paste0(base, "/hits")))))
}

test_that("429 is retried for GET, honouring Retry-After, but not for POST", {
  f <- local_flaky()
  client <- ApiClient$new(Configuration$new(host = f$base))
  expect_true(client$call_api("/throttled")$ok)
  expect_error(client$call_api("/throttled-post", "POST", body = list(a = 1)),
               class = "rk8s_too_many_requests")
  expect_equal(f$hits()$throttled, 3L)
  expect_equal(f$hits()$`throttled-post`, 1L)
})

test_that("5xx is retried for GET but not for POST", {
  f <- local_flaky()
  client <- ApiClient$new(Configuration$new(host = f$base))
  expect_true(client$call_api("/flaky")$ok)
  expect_error(client$call_api("/flaky", "POST", body = list(a = 1)),
               class = "rk8s_api_error")
  expect_equal(f$hits()$`flaky-post`, 1L)
})

test_that("max_retries = 0 disables retries", {
  f <- local_flaky()
  cfg <- Configuration$new(host = f$base)
  cfg$max_retries <- 0L
  expect_error(ApiClient$new(cfg)$call_api("/throttled"), class = "rk8s_api_error")
  expect_equal(f$hits()$throttled, 1L)
})

test_that("DynamicResource$list fetches every page; explicit limit returns one", {
  f <- local_fake_api(pods = c("a", "b", "c", "d", "e"))
  res <- DynamicResource$new(f$client, list(
    api_version = "v1", kind = "Pod", name = "pods", namespaced = TRUE,
    base_path = "/api/v1"))
  all <- res$list(namespace = "default", page_size = 2)
  expect_equal(vapply(all$items, function(x) x$metadata$name, ""),
               c("a", "b", "c", "d", "e"))
  expect_null(all$metadata[["continue"]])

  one <- res$list(namespace = "default", limit = 2)
  expect_length(one$items, 2)
  expect_equal(one$metadata[["continue"]], "2")
})

# A raw HTTP server: the first request is read and the connection closed
# with no answer (as if it dropped after the server acted on it); later
# requests get a 404 Status.
local_drop_then_404 <- function(.env = parent.frame()) {
  skip_if_not_installed("callr")
  port <- pick_free_port()
  proc <- callr::r_bg(function(port) {
    srv <- serverSocket(port)
    n <- 0L
    repeat {
      con <- socketAccept(srv, blocking = TRUE, open = "r+b", timeout = 2)
      first <- readLines(con, n = 1)
      if (!length(first)) { close(con); next }   # a readiness probe
      n <- n + 1L
      repeat {   # read the rest of the request head
        l <- readLines(con, n = 1)
        if (!length(l) || !nzchar(sub("\r$", "", l))) break
      }
      if (n > 1L) {
        body <- '{"kind":"Status","apiVersion":"v1","status":"Failure","reason":"NotFound","code":404,"message":"configmaps \\"c\\" not found"}'
        writeLines(c("HTTP/1.1 404 Not Found", "Content-Type: application/json",
                     paste("Content-Length:", nchar(body)), "Connection: close",
                     "", body), con, sep = "\r\n")
        flush(con)
      }
      close(con)
    }
  }, args = list(port = port))
  withr::defer(proc$kill(), envir = .env)
  deadline <- Sys.time() + 10
  while (Sys.time() < deadline &&
         is.null(tryCatch({ s <- suppressWarnings(socketConnection(
                              "127.0.0.1", port, open = "r+b", blocking = TRUE, timeout = 1))
                            close(s); TRUE }, error = function(e) NULL))) {
    Sys.sleep(0.1)
  }
  sprintf("http://127.0.0.1:%d", port)
}

test_that("a DELETE whose first attempt dropped and whose retry 404s succeeded", {
  url <- local_drop_then_404()
  client <- ApiClient$new(Configuration$new(host = url))
  out <- client$call_api("/api/v1/namespaces/default/configmaps/c", "DELETE")
  expect_equal(out$status, "Success")
  expect_match(out$message, "already gone")
})

test_that("a plain 404 on DELETE is still not found", {
  url <- local_drop_then_404()
  client <- ApiClient$new(Configuration$new(host = url, max_retries = 0))
  # First request: dropped, no retries allowed -> connection error.
  expect_error(client$call_api("/x", "DELETE"), class = "rk8s_connection_error")
  expect_error(client$call_api("/api/v1/namespaces/default/configmaps/c", "DELETE"),
               class = "rk8s_not_found")
})
