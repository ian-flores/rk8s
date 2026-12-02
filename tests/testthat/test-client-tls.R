# Client TLS options, including the Schannel (Windows) differences.

test_that("curl_uses_schannel looks only at the active backend", {
  expect_true(curl_uses_schannel("Schannel"))
  expect_true(curl_uses_schannel("(OpenSSL/3.1.2) Schannel"))
  expect_false(curl_uses_schannel("OpenSSL/3.1.2 (Schannel)"))
  expect_false(curl_uses_schannel("LibreSSL/3.3.6 (SecureTransport)"))
  expect_false(curl_uses_schannel("OpenSSL/3.0.13"))
})

test_that("an untrusted CA on Schannel explains the fix", {
  msg <- paste("SSL peer certificate or SSH remote key was not OK:",
               "schannel: SEC_E_UNTRUSTED_ROOT (0x80090325) - The certificate",
               "chain was issued by an authority that is not trusted.")
  e <- tryCatch(connection_stop("https://k:6443", msg, schannel = TRUE),
                rk8s_connection_error = function(e) e)
  expect_match(conditionMessage(e), "CURL_SSL_BACKEND=openssl", fixed = TRUE)
  expect_match(conditionMessage(e), "Windows certificate store")
  expect_equal(e$curl_message, msg)
  # Not on other backends, and not for other TLS failures.
  e <- tryCatch(connection_stop("https://k:6443", msg, schannel = FALSE),
                rk8s_connection_error = function(e) e)
  expect_no_match(conditionMessage(e), "CURL_SSL_BACKEND")
  e <- tryCatch(connection_stop("https://k:6443", "schannel: timed out",
                                schannel = TRUE),
                rk8s_connection_error = function(e) e)
  expect_no_match(conditionMessage(e), "CURL_SSL_BACKEND")
})

test_that("client certificates are passed as PEM files outside Schannel", {
  expect_equal(client_cert_options(NULL, NULL, schannel = FALSE), list())
  expect_equal(client_cert_options("/c.pem", "/k.pem", schannel = FALSE),
               list(sslcert = "/c.pem", sslkey = "/k.pem"))
})

test_that("on Schannel a client certificate is refused with the fix", {
  expect_error(client_cert_options(pki("client"), pki("client-key"),
                                   schannel = TRUE),
               "CURL_SSL_BACKEND=openssl", class = "rk8s_config_error")
  expect_equal(client_cert_options(NULL, NULL, schannel = TRUE), list())
})

test_that("requests authenticate with a client certificate over verified TLS", {
  f <- local_fake_kubelet(client_ca = pki("ca"))
  cl <- ApiClient$new(Configuration$new(
    host = f$host, cert_file = pki("client"), key_file = pki("client-key"),
    ssl_ca_cert = f$ca))
  if (curl_uses_schannel()) {
    expect_error(cl$call_api("/api/v1/namespaces/{namespace}/pods/{name}",
                             path_params = list(namespace = "ns", name = "pod")),
                 "CURL_SSL_BACKEND=openssl", class = "rk8s_config_error")
    skip("Schannel cannot use client certificates")
  }
  pod <- cl$call_api("/api/v1/namespaces/{namespace}/pods/{name}",
                     path_params = list(namespace = "ns", name = "pod"))
  expect_equal(pod$status$phase, "Running")
  expect_true(any(f$log() == "CLIENT cn=test-user"))

  # Without a certificate the server refuses the handshake.
  anon <- ApiClient$new(Configuration$new(
    host = f$host, api_key = list(authorization = "Bearer good-token"),
    ssl_ca_cert = f$ca, max_retries = 0))
  expect_error(anon$call_api("/api/v1/namespaces/{namespace}/pods/{name}",
                             path_params = list(namespace = "ns", name = "pod")),
               class = "rk8s_connection_error")
})
