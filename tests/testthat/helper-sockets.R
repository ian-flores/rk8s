# Socket helpers shared by the port-forward and loopback tests.

# Addresses a TCP port is listening on, from lsof or ss; NULL when neither
# tool is available.
listen_addresses <- function(port) {
  if (nzchar(Sys.which("lsof"))) {
    out <- suppressWarnings(system2("lsof", c("-nP", paste0("-iTCP:", port),
                                              "-sTCP:LISTEN"),
                                    stdout = TRUE, stderr = FALSE))
    return(sub("^.*TCP (\\S+):[0-9]+ \\(LISTEN\\).*$", "\\1",
               grep("LISTEN", out, value = TRUE)))
  }
  if (nzchar(Sys.which("ss"))) {
    out <- suppressWarnings(system2("ss", c("-ltnH", paste0("sport = :", port)),
                                    stdout = TRUE, stderr = FALSE))
    return(sub(":[0-9]+$", "", vapply(strsplit(trimws(out), "\\s+"),
                                      function(f) f[4], "")))
  }
  NULL
}
