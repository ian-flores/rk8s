# Fake API server for the condition-class / retry / timeout tests.
errors_app <- function() {
  app <- webfakes::new_app()
  app$locals$hits <- list()
  hit <- function(req, key) {
    n <- (req$app$locals$hits[[key]] %||% 0L) + 1L
    req$app$locals$hits[[key]] <- n
    n
  }
  reasons <- c(`400` = "BadRequest", `401` = "Unauthorized",
               `403` = "Forbidden", `404` = "NotFound",
               `409` = "AlreadyExists", `410` = "Expired",
               `422` = "Invalid", `429` = "TooManyRequests",
               `500` = "InternalError", `503` = "ServiceUnavailable")
  app$get("/status/:code", function(req, res) {
    code <- as.integer(req$params$code)
    res$set_header("Retry-After", "0")
    res$set_status(code)$send_json(list(
      kind = "Status", apiVersion = "v1", status = "Failure",
      message = paste("synthetic", code), reason = reasons[[as.character(code)]],
      code = code), auto_unbox = TRUE)
  })
  app$get("/api/v1/namespaces/:ns/pods/:name", function(req, res) {
    res$set_status(404L)$send_json(list(
      kind = "Status", apiVersion = "v1", status = "Failure",
      message = sprintf('pods "%s" not found', req$params$name),
      reason = "NotFound", code = 404L), auto_unbox = TRUE)
  })
  app$get("/apis/example.com/v1", function(req, res) {
    res$set_status(404L)$send_json(list(
      kind = "Status", status = "Failure", message = "the server could not find the requested resource",
      reason = "NotFound", code = 404L), auto_unbox = TRUE)
  })
  throttle <- function(key) function(req, res) {
    if (hit(req, key) <= 1) {
      res$set_header("Retry-After", "0")
      return(res$set_status(429L)$send_json(list(code = 429L), auto_unbox = TRUE))
    }
    res$send_json(list(ok = TRUE), auto_unbox = TRUE)
  }
  app$put("/throttled", throttle("put"))
  app$delete("/throttled", throttle("delete"))
  app$patch("/throttled", function(req, res) {
    key <- paste0("patch-", req$get_header("Content-Type") %||% "")
    throttle(key)(req, res)
  })
  app$get("/slow", function(req, res) {
    Sys.sleep(3)
    res$send_json(list(ok = TRUE), auto_unbox = TRUE)
  })
  app$get("/ua", function(req, res) {
    res$send_json(list(ua = req$get_header("User-Agent")), auto_unbox = TRUE)
  })
  app$get("/hits", function(req, res) res$send_json(req$app$locals$hits, auto_unbox = TRUE))
  app
}
environment(errors_app) <- list2env(
  list(`%||%` = function(x, y) if (is.null(x)) y else x), parent = baseenv())

local_errors_api <- function(.env = parent.frame()) {
  skip_if_not_installed("webfakes")
  web <- webfakes::local_app_process(errors_app(), .local_envir = .env)
  base <- sub("/$", "", web$url())
  list(base = base,
       client = ApiClient$new(Configuration$new(host = base)),
       hits = function() httr2::resp_body_json(httr2::req_perform(
         httr2::request(paste0(base, "/hits")))))
}

# URL of a localhost port with nothing listening on it (a fake server that
# was started and stopped again).
closed_url <- function() {
  skip_if_not_installed("webfakes")
  web <- webfakes::new_app_process(webfakes::new_app())
  url <- sub("/$", "", web$url())
  web$stop()
  url
}
