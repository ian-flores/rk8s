# TEMPORARY: diagnoses client-certificate TLS on macOS/Windows CI. Remove before merge.

test_that("mtls diagnostics", {
  skip_on_os(c("linux", "solaris"))
  f <- local_fake_kubelet(client_ca = pki("ca"))
  port <- sub(".*:", "", f$host)
  py <- system2(Sys.which("python3"), c("-c", shQuote(
    "import ssl,sys; print(sys.version.split()[0], ssl.OPENSSL_VERSION)")),
    stdout = TRUE)
  out <- c(paste("python", py), paste("ssl", curl::curl_version()$ssl_version),
           paste("libcurl", curl::curl_version()$version))
  cc <- client_cert_options(pki("client"), pki("client-key"))
  for (v in list(list("default", 0L), list("tls1.2 max", bitwOr(6L, 0x00060000L)))) {
    log <- character()
    r <- tryCatch({
      h <- do.call(curl::new_handle, c(list(verbose = TRUE, cainfo = f$ca,
        sslversion = v[[2]],
        debugfunction = function(type, data)
          if (type == 0L) log <<- c(log, rawToChar(data))), cc))
      curl::curl_fetch_memory(paste0("https://127.0.0.1:", port,
        "/api/v1/namespaces/ns/pods/pod"), handle = h)$status_code
    }, error = function(e) conditionMessage(e))
    out <- c(out, paste("==", v[[1]], "->", r),
             paste0("   ", grep("TLSv|SSL connection|schannel", trimws(log),
                               value = TRUE)))
  }
  out <- c(out, "server log:", f$log())
  fail(paste(c("MTLS-DIAG-BEGIN", out, "MTLS-DIAG-END"), collapse = "\n"))
})
