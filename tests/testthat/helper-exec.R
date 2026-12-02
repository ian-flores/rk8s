# Fake API server for exec / port-forward tests: fixtures/fake_kubelet.py
# serves wss:// exec and portforward plus the few plain HTTPS endpoints the
# exec path calls first (pod GET, TokenRequest). See the fixture header.

# Static test PKI (tools/gen-test-pki.sh): a CA, leaf certificates it signed
# for "127.0.0.1" and "kubernetes.invalid", a client certificate, and an
# unrelated CA. A leaf signed by a separate CA is what real clusters use, and
# Schannel (curl's TLS backend on Windows) refuses a self-signed leaf used as
# its own trust anchor.
pki <- function(name) test_path("fixtures", "pki", paste0(name, ".pem"))

pki_server <- function(cn) {
  switch(cn, "127.0.0.1" = "server-127", "kubernetes.invalid" = "server-invalid",
         stop("no test certificate for ", cn))
}

# Starts fixtures/fake_kubelet.py with the test certificate for `cn`. Returns
# the URL, the CA file a client should trust, a temp dir, and a reader for
# the server's request log. FAKE_* settings are read from the environment
# (set them with withr::local_envvar() before calling); `client_ca` makes the
# server require a client certificate signed by that CA.
local_fake_kubelet <- function(cn = "127.0.0.1", client_ca = NULL,
                               .env = parent.frame()) {
  skip_on_cran()
  skip_if_not_installed("nanonext", "1.10.3")
  skip_if_not_installed("processx")
  py <- Sys.which("python3")
  skip_if(!nzchar(py), "python3 not available")

  d <- withr::local_tempdir(.local_envir = .env)
  portfile <- file.path(d, "port"); logfile <- file.path(d, "log")
  file.create(logfile)
  env <- if (is.null(client_ca)) character() else
    c("current", FAKE_CLIENT_CA = normalizePath(client_ca))
  # macOS's LibreSSL 3.3 sends a TLS 1.3 client CertificateVerify that
  # OpenSSL 4 servers reject (decode_error); the API server (Go) accepts it.
  # Cap only this fixture so the client-certificate tests still run there.
  if (length(env) && grepl("^LibreSSL", curl::curl_version()$ssl_version)) {
    env <- c(env, FAKE_MAX_TLS12 = "1")
  }
  proc <- processx::process$new(
    py, c(test_path("fixtures", "fake_kubelet.py"), pki(pki_server(cn)),
          pki(paste0(pki_server(cn), "-key")), portfile, logfile),
    stdout = "|", stderr = "|", env = if (length(env)) env else NULL)
  withr::defer(proc$kill(), envir = .env)
  # Generous: a cold Python start on a CI Windows runner has taken >10s.
  deadline <- Sys.time() + 30
  while (!file.exists(portfile)) {
    if (!proc$is_alive()) stop("fake kubelet died: ", proc$read_all_error())
    if (Sys.time() > deadline) stop("fake kubelet did not start")
    Sys.sleep(0.05)
  }
  list(host = paste0("https://127.0.0.1:", readLines(portfile, warn = FALSE)),
       ca = pki("ca"), dir = d, log = function() readLines(logfile))
}

fake_client <- function(f, token = "good-token", ca = f$ca, verify = TRUE) {
  ApiClient$new(Configuration$new(
    host = f$host, api_key = list(authorization = paste("Bearer", token)),
    ssl_ca_cert = ca, verify_ssl = verify))
}

