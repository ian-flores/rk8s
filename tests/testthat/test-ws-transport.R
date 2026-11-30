# ---- ws_plan(): decisions made before any network I/O -----------------------

plan_cfg <- function(host = "https://k:6443", token = "t", ...) {
  cfg <- Configuration$new(
    host = host,
    api_key = if (!is.null(token)) list(authorization = paste("Bearer", token))
              else list(), ...)
  cfg
}

test_that("ws_plan builds the URL, auth and subprotocol headers", {
  p <- ws_plan(plan_cfg(ssl_ca_cert = "/ca.pem"), "/api/v1/x/exec",
               c("command=ls", "stdin=false"))
  expect_equal(p$url, "wss://k:6443/api/v1/x/exec?command=ls&stdin=false")
  expect_equal(p$headers[["Authorization"]], "Bearer t")
  expect_equal(p$headers[["Sec-WebSocket-Protocol"]], "v4.channel.k8s.io")
  expect_equal(p$ca, "/ca.pem")
  expect_true(p$verify)

  p2 <- ws_plan(plan_cfg(host = "http://k:8080/"), "/p")
  expect_equal(p2$url, "ws://k:8080/p")
  expect_null(p2$ca)
})

test_that("ws_plan falls back to the system CA bundle, or errors without one", {
  local_mocked_bindings(system_ca_bundle = function(...) "/sys/bundle.pem")
  expect_equal(ws_plan(plan_cfg(), "/p")$ca, "/sys/bundle.pem")
  local_mocked_bindings(system_ca_bundle = function(...) NULL)
  expect_error(ws_plan(plan_cfg(), "/p"), "needs a CA certificate",
               class = "rk8s_config_error")
})

test_that("on Windows only a kubeconfig CA or SSL_CERT_FILE is used", {
  withr::local_envvar(SSL_CERT_FILE = "", CURL_CA_BUNDLE = "")
  expect_null(system_ca_bundle("windows"))
  expect_error(ws_plan(plan_cfg(), "/p", os = "windows"),
               "certificate-authority-data", class = "rk8s_config_error")
  # a kubeconfig CA works as everywhere else
  expect_equal(ws_plan(plan_cfg(ssl_ca_cert = "/ca.pem"), "/p",
                       os = "windows")$ca, "/ca.pem")
  # SSL_CERT_FILE is honoured
  ca <- withr::local_tempfile(lines = "x")
  withr::local_envvar(SSL_CERT_FILE = ca)
  expect_equal(system_ca_bundle("windows"), ca)
})

test_that("a kubeconfig proxy-url is refused rather than silently ignored", {
  cfg <- plan_cfg(ssl_ca_cert = "/ca.pem", proxy = "http://proxy:3128")
  expect_error(ws_plan(cfg, "/p"), "proxy-url", class = "rk8s_config_error")
})

test_that("basic-auth users get a clear error instead of a 401", {
  cfg <- plan_cfg(token = NULL, username = "admin", password = "pw",
                  ssl_ca_cert = "/ca.pem")
  expect_error(ws_plan(cfg, "/p"), "basic auth", class = "rk8s_config_error")
})

test_that("insecure-skip-tls-verify disables verification only when asked", {
  p <- ws_plan(plan_cfg(verify_ssl = FALSE), "/p")
  expect_null(p$ca)
  expect_false(p$verify)
})

test_that("client-cert-only users get an actionable error", {
  cfg <- plan_cfg(token = NULL, cert_file = "/c.pem", key_file = "/k.pem",
                  ssl_ca_cert = "/ca.pem")
  expect_error(ws_plan(cfg, "/p"), "only has client-certificate auth",
               class = "rk8s_config_error")
  # and names the way out, with a copy-paste example
  expect_error(ws_plan(cfg, "/p"), "kube_token\\(k, \"my-sa\"")
  # with a token as well, the token is used
  cfg$api_key <- list(authorization = "Bearer t")
  expect_equal(ws_plan(cfg, "/p")$headers[["Authorization"]], "Bearer t")
})

test_that("tls-server-name is refused rather than silently ignored", {
  cfg <- plan_cfg(ssl_ca_cert = "/ca.pem")
  cfg$tls_server_name <- "kubernetes.internal"
  expect_error(ws_plan(cfg, "/p"), "tls-server-name",
               class = "rk8s_config_error")
})

# ---- against a fake API server over real TLS --------------------------------

test_that("pod_exec runs over verified TLS: stdout, stderr, stdin, exit code", {
  skip_if_curl_schannel()  # the pre-flight pod GET goes through curl
  f <- local_fake_kubelet()
  cl <- fake_client(f)

  r <- pod_exec(cl, "ns", "pod", c("ls", "-la"), timeout = 10)
  expect_false(r$timed_out)
  expect_equal(r$stdout, "ran: ls -la\n")
  expect_equal(r$stderr, "a warning\n")
  expect_equal(r$exit_code, 0L)

  r2 <- pod_exec(cl, "ns", "pod", c("cat"), stdin_data = "piped in", timeout = 10)
  expect_equal(r2$stdout, "ran: cat\npiped in")

  r3 <- pod_exec(cl, "ns", "pod", "false", timeout = 10)
  expect_equal(r3$exit_code, 1L)

  expect_true(all(grepl(
    "auth=Bearer good-token proto=v5.channel.k8s.io, v4.channel.k8s.io$",
    grep("^REQUEST", f$log(), value = TRUE))))
})

test_that("stdin EOF needs v5; against a v4-only server the session is bounded", {
  skip_if_curl_schannel()  # the pre-flight pod GET goes through curl
  # v5 (preferred) closes stdin, so `cat` finishes.
  f <- local_fake_kubelet()
  r <- pod_exec(fake_client(f), "ns", "pod", "cat", stdin_data = "x", timeout = 10)
  expect_false(r$timed_out)
  expect_equal(r$stdout, "ran: cat\nx")

  # A v4-only server ignores the close message, so `cat` never sees EOF;
  # the timeout still ends the session and the output so far is returned.
  withr::local_envvar(FAKE_PROTOCOLS = "v4.channel.k8s.io")
  f4 <- local_fake_kubelet()
  r4 <- pod_exec(fake_client(f4), "ns", "pod", "cat", stdin_data = "y", timeout = 2)
  expect_true(r4$timed_out)
  expect_equal(r4$stdout, "ran: cat\ny")
  # without stdin, v4 sessions end normally
  expect_equal(pod_exec(fake_client(f4), "ns", "pod", "ls", timeout = 10)$exit_code, 0L)
})

test_that("exec ends promptly however the server closes the connection", {
  skip_if_curl_schannel()  # the pre-flight pod GET goes through curl
  for (mode in c("abrupt", "graceful", "tcp")) {
    withr::local_envvar(FAKE_CLOSE_MODE = mode)
    f <- local_fake_kubelet()
    t0 <- Sys.time()
    r <- pod_exec(fake_client(f), "ns", "pod", "ls", timeout = 10)
    expect_false(r$timed_out, label = mode)
    expect_lt(as.numeric(difftime(Sys.time(), t0, units = "secs")), 3)
  }
})

test_that("an untrusted server certificate is refused before the token is sent", {
  f <- local_fake_kubelet()
  other <- withr::local_tempfile(fileext = ".pem")
  writeLines(test_cert("127.0.0.1", slot = "other")$client[1], other)
  # The pod GET (curl) fails the TLS handshake before anything is sent.
  expect_error(pod_exec(fake_client(f, ca = other), "ns", "pod", "ls"))
  Sys.sleep(0.2)
  expect_false(any(grepl("^(REQUEST|HTTP)", f$log())))
  # and the WebSocket dial on its own refuses it too, with the TLS hint
  expect_error(ws_connect(fake_client(f, ca = other)$configuration,
                          "/api/v1/namespaces/ns/pods/pod/exec", "command=ls"),
               "could not open WebSocket.*Cryptographic error.*did not verify",
               class = "rk8s_connection_error")
  Sys.sleep(0.2)
  expect_false(any(grepl("^(REQUEST|HTTP)", f$log())))
})

test_that("a certificate for another hostname is refused", {
  f <- local_fake_kubelet(cn = "kubernetes.invalid")
  # The CA is the server's own cert, so the chain verifies; only the name
  # (kubernetes.invalid vs 127.0.0.1) is wrong.
  expect_error(pod_exec(fake_client(f), "ns", "pod", "ls"))
  expect_error(ws_connect(fake_client(f)$configuration, "/p"),
               "Cryptographic error")
  Sys.sleep(0.2)
  expect_false(any(grepl("^(REQUEST|HTTP)", f$log())))
})

test_that("insecure-skip-tls-verify still connects when explicitly set", {
  f <- local_fake_kubelet(cn = "kubernetes.invalid")
  r <- pod_exec(fake_client(f, ca = NULL, verify = FALSE), "ns", "pod", "ls",
                timeout = 10)
  expect_equal(r$exit_code, 0L)
})

test_that("a rejected token surfaces as the API server's 401", {
  skip_if_curl_schannel()  # the pre-flight pod GET goes through curl
  f <- local_fake_kubelet()
  expect_error(pod_exec(fake_client(f, token = "bad"), "ns", "pod", "ls"),
               class = "rk8s_api_error")
  expect_true(any(grepl("^HTTP GET .* auth=Bearer bad", f$log())))
  # a refused upgrade on its own is a connection error without the TLS hint
  e <- tryCatch(ws_connect(fake_client(f, token = "bad")$configuration,
                           "/api/v1/namespaces/ns/pods/pod/exec"),
                error = function(e) e)
  expect_s3_class(e, "rk8s_connection_error")
  expect_no_match(conditionMessage(e), "certificate|Cryptographic")
})

test_that("PodPortForwardSession round-trips bytes and swallows port headers", {
  skip_if_curl_schannel()  # the pre-flight pod GET goes through curl
  f <- local_fake_kubelet()
  pf <- pod_port_forward_open(fake_client(f), "ns", "pod", ports = 8080)
  withr::defer(pf$close())
  got <- raw(0)
  pf$on_data(8080, function(b) got <<- c(got, b))
  pf$write(8080, "ping")
  deadline <- Sys.time() + 5
  while (length(got) < 4 && Sys.time() < deadline) pf$pump(0.1)
  expect_equal(rawToChar(got), "PING")
  expect_false(pf$is_closed())
  pf$close()
  expect_true(pf$is_closed())
})

test_that("pod_port_forward bridges a local TCP port through the WebSocket", {
  skip_if_curl_schannel()  # the pre-flight pod GET goes through curl
  f <- local_fake_kubelet()
  skip_if_not_installed("callr")
  # The bridge runs in a child process that loads the *installed* rk8s.
  skip_if_not(callr::r(function() {
    requireNamespace("rk8s", quietly = TRUE) &&
      exists("ws_connect", envir = asNamespace("rk8s"))
  }), "installed rk8s predates the nanonext transport")

  fwd <- pod_port_forward(fake_client(f), "ns", "pod", remote_port = 8080)
  withr::defer(fwd$close())
  con <- socketConnection("127.0.0.1", fwd$port, blocking = TRUE,
                          open = "r+b", timeout = 5)
  withr::defer(close(con))
  writeBin(charToRaw("hello bridge"), con)
  got <- raw(0)
  deadline <- Sys.time() + 5
  while (length(got) < 12 && Sys.time() < deadline) {
    got <- c(got, readBin(con, raw(), 64))
  }
  expect_equal(rawToChar(got), "HELLO BRIDGE")
})
