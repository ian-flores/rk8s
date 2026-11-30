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

test_that("on Schannel client certificates become a cached PKCS#12 file", {
  d <- withr::local_tempdir()
  cf <- file.path(d, "c.pem"); kf <- file.path(d, "k.pem")
  file.copy(pki("client"), cf); file.copy(pki("client-key"), kf)

  o <- client_cert_options(cf, kf, schannel = TRUE)
  expect_equal(o$sslcerttype, "P12")
  expect_null(o$sslkey)
  p12 <- openssl::read_p12(o$sslcert, password = "")
  expect_match(p12$cert$subject, "test-user")
  expect_equal(as.list(p12$key)$pubkey, as.list(openssl::read_key(kf))$pubkey)

  # Same contents: the same file. Rotated credentials: a new one.
  expect_equal(client_cert_options(cf, kf, schannel = TRUE)$sslcert, o$sslcert)
  file.copy(pki("server-127"), cf, overwrite = TRUE)
  file.copy(pki("server-127-key"), kf, overwrite = TRUE)
  o2 <- client_cert_options(cf, kf, schannel = TRUE)
  expect_false(identical(o2$sslcert, o$sslcert))
  expect_match(openssl::read_p12(o2$sslcert, password = "")$cert$subject,
               "127.0.0.1")
})

test_that("an unreadable client certificate is a config error", {
  expect_error(client_cert_options("/nope.pem", "/nope.key", schannel = TRUE),
               "cannot read client certificate", class = "rk8s_config_error")
  bad <- withr::local_tempfile(lines = "not a certificate")
  expect_error(client_cert_options(bad, bad, schannel = TRUE),
               "PKCS#12", class = "rk8s_config_error")
})

test_that("requests authenticate with a client certificate over verified TLS", {
  # Runs on every platform; on Windows this is the Schannel PKCS#12 path.
  f <- local_fake_kubelet(client_ca = pki("ca"))
  cl <- ApiClient$new(Configuration$new(
    host = f$host, cert_file = pki("client"), key_file = pki("client-key"),
    ssl_ca_cert = f$ca))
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
