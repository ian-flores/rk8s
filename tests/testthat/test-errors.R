test_that("HTTP errors carry the documented class hierarchy and fields", {
  f <- local_errors_api()
  cfg <- f$client$configuration
  cfg$max_retries <- 0L
  specific <- c(`401` = "rk8s_unauthorized", `403` = "rk8s_forbidden",
                `404` = "rk8s_not_found", `409` = "rk8s_conflict",
                `410` = "rk8s_gone", `422` = "rk8s_invalid",
                `429` = "rk8s_too_many_requests", `500` = "rk8s_server_error",
                `503` = "rk8s_server_error")
  for (code in names(specific)) {
    e <- tryCatch(f$client$call_api(paste0("/status/", code)),
                  error = function(e) e)
    expect_equal(class(e), c(paste0("rk8s_http_", code), specific[[code]],
                             "rk8s_api_error", "rk8s_error", "error",
                             "condition"), info = code)
    expect_identical(e$status, as.integer(code))
    expect_equal(e$path, paste0("/status/", code))
    expect_equal(e$method, "GET")
    expect_equal(e$body$kind, "Status")
    expect_match(conditionMessage(e), paste("synthetic", code))
    expect_s3_class(e$exception, "ApiException")
    expect_identical(e$exception$status, as.integer(code))
    expect_null(e$call)
  }
  e <- tryCatch(f$client$call_api("/status/409"), error = function(e) e)
  expect_equal(e$reason, "AlreadyExists")
  # A status without a specific class still gets the generic ones.
  e <- tryCatch(f$client$call_api("/status/400"), error = function(e) e)
  expect_equal(class(e)[1:3], c("rk8s_http_400", "rk8s_api_error", "rk8s_error"))
})

test_that("typed methods and the dynamic client raise rk8s_not_found", {
  f <- local_errors_api()
  core <- CoreV1Api$new(f$client)
  got <- tryCatch(core$read_namespaced_pod(name = "nope", namespace = "default"),
                  rk8s_not_found = function(e) "caught")
  expect_equal(got, "caught")
  e <- tryCatch(core$read_namespaced_pod(name = "nope", namespace = "default"),
                rk8s_api_error = function(e) e)
  expect_equal(e$exception$status, 404L)  # old access pattern still works
  expect_equal(e$reason, "NotFound")
  expect_equal(e$path, "/api/v1/namespaces/default/pods/nope")
})

test_that("a 404 on a discovery path explains the group/version is not served", {
  f <- local_errors_api()
  e <- tryCatch(DynamicClient$new(f$client)$resource("example.com/v1", "Widget"),
                error = function(e) e)
  expect_s3_class(e, "rk8s_not_found")
  expect_s3_class(e, "rk8s_unknown_resource")
  expect_match(conditionMessage(e), "'example.com/v1' is not served")
  expect_match(conditionMessage(e), "CRD not installed or not yet Established?",
               fixed = TRUE)
})

test_that("connection refused raises rk8s_connection_error naming the host", {
  url <- closed_url()
  cfg <- Configuration$new(host = url, max_retries = 0L)
  e <- tryCatch(ApiClient$new(cfg)$call_api("/api"), error = function(e) e)
  expect_s3_class(e, "rk8s_connection_error")
  expect_s3_class(e, "rk8s_error")
  expect_equal(e$host, url)
  expect_match(conditionMessage(e), url, fixed = TRUE)
  expect_true(nzchar(e$curl_message))
  expect_false(grepl("Failed to perform HTTP request", e$curl_message))
  expect_null(e$call)
})

test_that("an unroutable host fails fast with the connect timeout, without retries", {
  cfg <- Configuration$new(host = "https://10.255.255.1:6443",
                           connect_timeout = 0.3, max_retries = 3L)
  t0 <- Sys.time()
  e <- tryCatch(ApiClient$new(cfg)$call_api("/api"), error = function(e) e)
  elapsed <- as.numeric(difftime(Sys.time(), t0, units = "secs"))
  expect_s3_class(e, "rk8s_connection_error")
  expect_match(conditionMessage(e), "10.255.255.1", fixed = TRUE)
  expect_lt(elapsed, 3)
})

test_that("the total timeout bounds a slow response", {
  f <- local_errors_api()
  cfg <- Configuration$new(host = f$base, timeout = 0.5, max_retries = 0L)
  t0 <- Sys.time()
  e <- tryCatch(ApiClient$new(cfg)$call_api("/slow"), error = function(e) e)
  expect_s3_class(e, "rk8s_connection_error")
  expect_true(e$timed_out)
  expect_lt(as.numeric(difftime(Sys.time(), t0, units = "secs")), 2.5)
})

test_that("timeouts default to 5 s connect / 30 s total", {
  cfg <- Configuration$new()
  expect_equal(cfg$timeout, 30)
  expect_equal(cfg$connect_timeout, 5)
  expect_equal(cfg$max_retries, 3L)
})

test_that("retries are logged when rk8s.verbose is TRUE", {
  f <- local_errors_api()
  withr::local_options(rk8s.verbose = TRUE)
  expect_message(f$client$call_api("/throttled", "PUT", body = list(a = 1)),
                 "retry 1/3 for PUT /throttled in [0-9.]+s \\(HTTP 429\\)")
  withr::local_options(rk8s.verbose = FALSE)
  expect_silent(f$client$call_api("/throttled", "DELETE"))
})

test_that("429 is retried for PUT, DELETE and apply PATCH but not merge PATCH", {
  f <- local_errors_api()
  expect_true(f$client$call_api("/throttled", "PUT", body = list(a = 1))$ok)
  expect_true(f$client$call_api("/throttled", "DELETE")$ok)
  expect_true(f$client$call_api("/throttled", "PATCH", body = "a: 1",
                                content_type = "application/apply-patch+yaml")$ok)
  expect_error(f$client$call_api("/throttled", "PATCH", body = list(a = 1),
                                 content_type = "application/merge-patch+json"),
               class = "rk8s_too_many_requests")
  h <- f$hits()
  expect_equal(h$put, 2L)
  expect_equal(h$delete, 2L)
  expect_equal(h$`patch-application/apply-patch+yaml`, 2L)
  expect_equal(h$`patch-application/merge-patch+json`, 1L)
})

test_that("retry_policy covers the documented methods", {
  expect_equal(retry_policy("POST")$statuses, integer())
  expect_false(retry_policy("POST")$on_failure)
  expect_equal(retry_policy("GET")$statuses, c(429L, 500L, 502L, 503L, 504L))
  expect_equal(retry_policy("PUT")$statuses, 429L)
  expect_true(retry_policy("DELETE")$on_failure)
  expect_false(retry_policy("PATCH", "application/json-patch+json")$on_failure)
})

test_that("default user agent reflects the installed package version", {
  f <- local_errors_api()
  ua <- f$client$call_api("/ua")$ua
  expect_equal(ua, paste0("rk8s/", utils::packageVersion("rk8s")))
  expect_false(identical(ua, "rk8s/0.2.0"))
})

test_that("Configuration$new() accepts namespace, tls_server_name and retries", {
  cfg <- Configuration$new(host = "https://h:6443", namespace = "team",
                           tls_server_name = "api.internal", max_retries = 1,
                           timeout = 10, connect_timeout = 2)
  expect_equal(cfg$namespace, "team")
  expect_equal(cfg$tls_server_name, "api.internal")
  expect_identical(cfg$max_retries, 1L)
  cfg2 <- config_from_list(config_to_list(cfg))
  expect_equal(cfg2$namespace, "team")
  expect_equal(cfg2$tls_server_name, "api.internal")
  expect_equal(cfg2$timeout, 10)
  expect_equal(cfg2$connect_timeout, 2)
  cfg3 <- config_from_list(config_to_list(Configuration$new(timeout = NULL)))
  expect_null(cfg3$timeout)
})

test_that("kube() passes timeout and max_retries through", {
  client <- ApiClient$new(Configuration$new(host = "https://h:6443"))
  k <- kube(client = client, timeout = 7, max_retries = 0)
  expect_equal(k$client$configuration$timeout, 7)
  expect_identical(k$client$configuration$max_retries, 0L)
})

test_that("a Configuration without host is an rk8s_config_error", {
  expect_error(ApiClient$new(Configuration$new())$call_api("/api"),
               class = "rk8s_config_error")
})

test_that("exec plugin failures are rk8s_exec_error", {
  spec <- list(command = "rk8s-no-such-plugin-xyz", apiVersion =
                 "client.authentication.k8s.io/v1")
  expect_error(exec_plugin_run(spec), class = "rk8s_exec_error")
})

test_that("TLS failures are recognised so they are not retried", {
  expect_true(is_tls_failure("SSL certificate problem: unable to get local issuer certificate"))
  expect_true(is_tls_failure("schannel: TLS handshake failed"))
  expect_false(is_tls_failure("Failed to connect to 127.0.0.1 port 1: Connection refused"))
})
