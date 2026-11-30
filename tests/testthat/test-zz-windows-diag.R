# TEMPORARY: diagnoses Schannel CA handling on Windows CI. Remove before merge.

test_that("windows TLS diagnostics", {
  skip_on_os(c("mac", "linux", "solaris"))
  f <- local_fake_kubelet()
  port <- sub(".*:", "", f$host)
  ca <- normalizePath(f$ca)
  out <- c(
    paste("curl pkg", as.character(utils::packageVersion("curl"))),
    paste("libcurl", curl::curl_version()$version),
    paste("ssl", curl::curl_version()$ssl_version),
    paste("ca file", ca, file.exists(ca)),
    paste("CURL_SSL_BACKEND", Sys.getenv("CURL_SSL_BACKEND")),
    paste("CURL_CA_BUNDLE", Sys.getenv("CURL_CA_BUNDLE")))

  try_one <- function(label, host = "127.0.0.1", ...) {
    log <- character()
    url <- sprintf("https://%s:%s/api/v1/namespaces/ns/pods/pod", host, port)
    r <- tryCatch({
      h <- curl::new_handle(verbose = TRUE, ...,
        debugfunction = function(type, data) {
          if (type %in% c(0L)) log <<- c(log, rawToChar(data))
        })
      res <- curl::curl_fetch_memory(url, handle = h)
      paste("OK", res$status_code)
    }, error = function(e) paste("ERR", conditionMessage(e)))
    c(paste0("== ", label, ": ", r),
      paste0("   ", grep("schannel|SSL|TLS|cert|CA", trimws(log),
                         value = TRUE, ignore.case = TRUE)))
  }
  blob <- readChar(ca, file.size(ca), useBytes = TRUE)
  out <- c(out,
    try_one("cainfo", cainfo = ca),
    try_one("cainfo ssl_options=0", cainfo = ca, ssl_options = 0L),
    try_one("cainfo no_revoke", cainfo = ca, ssl_options = 2L),
    try_one("cainfo best_effort", cainfo = ca, ssl_options = 8L),
    try_one("cainfo localhost", host = "localhost", cainfo = ca),
    try_one("cainfo_blob", cainfo_blob = charToRaw(blob)),
    try_one("cainfo_blob best_effort", cainfo_blob = charToRaw(blob),
            ssl_options = 8L),
    try_one("cainfo native_ca", cainfo = ca, ssl_options = 16L),
    try_one("capath dir", capath = dirname(ca)),
    try_one("no verify", ssl_verifypeer = 0L, ssl_verifyhost = 0L))

  # OpenSSL backend in a fresh process (the backend is fixed at curl load).
  ossl <- tryCatch(callr::r(function(url, ca) {
    v <- curl::curl_version()$ssl_version
    r <- tryCatch(curl::curl_fetch_memory(url,
      handle = curl::new_handle(cainfo = ca))$status_code,
      error = function(e) conditionMessage(e))
    paste(v, "->", r)
  }, list(url = sprintf("https://127.0.0.1:%s/api/v1/namespaces/ns/pods/pod", port),
          ca = ca), env = c(callr::rcmd_safe_env(), CURL_SSL_BACKEND = "openssl")),
    error = function(e) paste("callr failed:", conditionMessage(e)))
  out <- c(out, paste("== openssl backend:", ossl))

  fail(paste(c("WINDOWS-DIAG-BEGIN", out, "WINDOWS-DIAG-END"), collapse = "\n"))
})
