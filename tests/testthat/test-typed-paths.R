# Every path parameter of every generated operation is one encoded path
# segment: "", "." and ".." (and "/" outside proxy paths and node log
# paths) are rejected before any request is made.

# Call `method` of `cls` with every path parameter set to `value` (and any
# required body set to an empty list); return the error, or NULL.
call_with_path_value <- function(cls, method, op, value, multi_value = value) {
  api <- get(cls, envir = asNamespace("rk8s"))$new(
    ApiClient$new(Configuration$new(host = "http://127.0.0.1:9", max_retries = 0)))
  args <- stats::setNames(
    lapply(op$path_json, function(j) if (j %in% c("path", "logpath")) multi_value else value),
    op$path_r)
  if (nzchar(op$body_r) && op$body_required) args[[op$body_r]] <- list()
  tryCatch({ do.call(api[[method]], args); NULL }, error = function(e) e)
}

test_that("no generated operation accepts '', '.' or '..' as a path parameter", {
  apis <- rk8s:::.gen_apis
  n <- 0L
  for (cls in names(apis)) for (method in names(apis[[cls]])) {
    op <- apis[[cls]][[method]]
    if (!length(op$path_json)) next
    for (bad in c("", ".", "..")) {
      e <- call_with_path_value(cls, method, op, bad)
      ok <- inherits(e, "error") && grepl("^Invalid ", conditionMessage(e))
      if (!ok) fail(sprintf("%s$%s accepted %s as a path parameter", cls,
                            method, deparse(bad)))
      n <- n + 1L
    }
  }
  expect_gt(n, 1000L)
})

test_that("only proxy and node-log paths keep slashes, and never dot segments", {
  apis <- rk8s:::.gen_apis
  for (cls in names(apis)) for (method in names(apis[[cls]])) {
    op <- apis[[cls]][[method]]
    single <- setdiff(op$path_json, c("path", "logpath"))
    if (length(single)) {
      e <- call_with_path_value(cls, method, op, "a/b", multi_value = "ok")
      expect_true(inherits(e, "error") && grepl("^Invalid ", conditionMessage(e)),
                  info = paste(cls, method, "a/b"))
    }
    if (any(op$path_json %in% c("path", "logpath"))) {
      e <- call_with_path_value(cls, method, op, "ok", multi_value = "a/../../secrets")
      expect_true(inherits(e, "error") && grepl("^Invalid ", conditionMessage(e)),
                  info = paste(cls, method, "dot segment"))
    }
  }
  cl <- ApiClient$new()
  expect_equal(cl$select_path("/api/v1/namespaces/{namespace}/pods/{name}/proxy/{path}",
                              list(namespace = "ns", name = "web",
                                   path = "metrics/a b?x")),
               "/api/v1/namespaces/ns/pods/web/proxy/metrics/a%20b%3Fx")
  expect_equal(cl$select_path("/logs/{logpath}", list(logpath = "pods/")),
               "/logs/pods/")
  expect_equal(cl$select_path("/x/{name}", list(name = "system:node")),
               "/x/system%3Anode")
})
