# Fake API server for exec / port-forward tests: fixtures/fake_kubelet.py
# serves wss:// exec and portforward plus the few plain HTTPS endpoints the
# exec path calls first (pod GET, TokenRequest). See the fixture header.

# write_cert() makes 4096-bit RSA keys (seconds each), so reuse them.
test_cert <- local({
  cache <- list()
  function(cn, slot = "a") {
    key <- paste(cn, slot)
    if (is.null(cache[[key]])) cache[[key]] <<- nanonext::write_cert(cn = cn)
    cache[[key]]
  }
})

# Starts fixtures/fake_kubelet.py with a fresh self-signed certificate for
# `cn`. Returns the URL, the CA file a client should trust, its temp dir, and
# a reader for the server's request log. FAKE_* settings are read from the
# environment (set them with withr::local_envvar() before calling).
local_fake_kubelet <- function(cn = "127.0.0.1", .env = parent.frame()) {
  skip_on_cran()
  skip_if_not_installed("nanonext", "1.10.3")
  skip_if_not_installed("processx")
  py <- Sys.which("python3")
  skip_if(!nzchar(py), "python3 not available")

  d <- withr::local_tempdir(.local_envir = .env)
  cert <- test_cert(cn)
  writeLines(cert$server[1], file.path(d, "cert.pem"))
  writeLines(cert$server[2], file.path(d, "key.pem"))
  portfile <- file.path(d, "port"); logfile <- file.path(d, "log")
  file.create(logfile)
  proc <- processx::process$new(
    py, c(test_path("fixtures", "fake_kubelet.py"), file.path(d, "cert.pem"),
          file.path(d, "key.pem"), portfile, logfile),
    stdout = "|", stderr = "|")
  withr::defer(proc$kill(), envir = .env)
  # Generous: a cold Python start on a CI Windows runner has taken >10s.
  deadline <- Sys.time() + 30
  while (!file.exists(portfile)) {
    if (!proc$is_alive()) stop("fake kubelet died: ", proc$read_all_error())
    if (Sys.time() > deadline) stop("fake kubelet did not start")
    Sys.sleep(0.05)
  }
  list(host = paste0("https://127.0.0.1:", readLines(portfile, warn = FALSE)),
       ca = file.path(d, "cert.pem"),
       dir = d, log = function() readLines(logfile))
}

skip_if_curl_schannel <- function() {
  # Multi-SSL builds list inactive backends in parentheses; check the active one.
  ssl <- gsub("\\([^)]*\\)", "", curl::curl_version()$ssl_version)
  skip_if(grepl("schannel", ssl, ignore.case = TRUE),
          "curl uses Schannel, which rejects the fixture's self-signed cert")
}

fake_client <- function(f, token = "good-token", ca = f$ca, verify = TRUE) {
  ApiClient$new(Configuration$new(
    host = f$host, api_key = list(authorization = paste("Bearer", token)),
    ssl_ca_cert = ca, verify_ssl = verify))
}

