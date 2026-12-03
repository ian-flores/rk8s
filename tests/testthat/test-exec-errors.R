# Exec / port-forward error paths and session verbs, against the fake API
# server in fixtures/fake_kubelet.py (see helper-exec.R).

# ---- argument checks (no network) -------------------------------------------

test_that("exec validates its arguments before touching the network", {
  cl <- ApiClient$new(Configuration$new(host = "https://127.0.0.1:1",
                                        api_key = list(authorization = "Bearer t"),
                                        ssl_ca_cert = "/ca.pem"))
  expect_error(pod_exec(cl, "ns", "pod"), "`command` must be a character")
  expect_error(pod_exec(cl, "ns", "pod", 1), "`command` must be a character")
  expect_error(pod_exec(cl, "ns", "pod", character()), "`command` must be")
  expect_error(pod_exec(cl, NULL, "pod", "ls"), "`namespace` must be")
  expect_error(pod_exec(cl, "ns", c("a", "b"), "ls"), "`name` must be")
  expect_error(pod_exec("nope", "ns", "pod", "ls"),
               "must be an ApiClient or a Kube session")
  expect_error(kube_exec(cl, "pod", "ls"), "must be a Kube session")
  expect_error(pod_port_forward_open(cl, "ns", "pod", ports = 0),
               "`ports` must be port numbers")
  expect_error(pod_port_forward_open(cl, "ns", "pod", ports = 80.5),
               "`ports` must be")
  k <- kube(client = cl, namespace = "ns")
  expect_error(kube_port_forward(k, "pod", c(80, 81)), "one port mapping")
  expect_error(kube_port_forward(k, "pod", "1:2:3"), "must look like")
  expect_error(kube_token(cl, "sa"), "must be a Kube session")
  expect_error(kube_token(k, "sa", duration = 60), "at least 600")
})

# ---- against the fake API server --------------------------------------------

test_that("a one-string command with spaces warns with the fix", {
  f <- local_fake_kubelet()
  expect_warning(r <- pod_exec(fake_client(f), "ns", "pod", "ls -la"),
                 "c\\('ls', '-la'\\)")
  expect_equal(r$exit_code, 0L)
  expect_no_warning(pod_exec(fake_client(f), "ns", "pod", c("ls", "-la")))
})

# ---- M4: failures are not swallowed -----------------------------------------

test_that("a command that cannot start raises rk8s_exec_error", {
  f <- local_fake_kubelet()
  e <- tryCatch(pod_exec(fake_client(f), "ns", "pod", "nosuchcmd"),
                error = function(e) e)
  expect_s3_class(e, "rk8s_exec_error")
  expect_s3_class(e, "rk8s_error")
  expect_match(conditionMessage(e), "executable file not found")
  expect_equal(e$status$reason, "InternalError")
  # non-zero exit codes are results, not errors
  expect_equal(pod_exec(fake_client(f), "ns", "pod", "false")$exit_code, 1L)
})

# ---- M5: the pod is checked first -------------------------------------------

test_that("a missing pod raises the API server's 404, not a socket error", {
  f <- local_fake_kubelet()
  e <- tryCatch(pod_exec(fake_client(f), "ns", "missing", "ls"),
                error = function(e) e)
  expect_s3_class(e, "rk8s_api_error")
  expect_equal(e$exception$status, 404L)
  expect_match(conditionMessage(e), 'pods "missing" not found')
  expect_no_match(conditionMessage(e), "Cryptographic|certificate")
  # swapped namespace / name gives the same clear 404
  e2 <- tryCatch(pod_exec(fake_client(f), "pod", "ns", "ls"),
                 error = function(e) e)
  expect_equal(e2$exception$status, 404L)
  # no WebSocket was attempted
  expect_false(any(grepl("^REQUEST", f$log())))
})

test_that("a forbidden pod raises the API server's 403", {
  f <- local_fake_kubelet()
  e <- tryCatch(pod_exec(fake_client(f), "ns", "forbidden", "ls"),
                error = function(e) e)
  expect_s3_class(e, "rk8s_api_error")
  expect_equal(e$exception$status, 403L)
  e2 <- tryCatch(pod_port_forward_open(fake_client(f), "ns", "forbidden", 80),
                 error = function(e) e)
  expect_equal(e2$exception$status, 403L)
})

test_that("stopped pods and ambiguous containers are explained", {
  f <- local_fake_kubelet()
  cl <- fake_client(f)
  expect_error(pod_exec(cl, "ns", "done", "ls"), "is Succeeded",
               class = "rk8s_exec_error")
  expect_error(pod_exec(cl, "ns", "multi", "ls"),
               "2 containers.*\"app\", \"sidecar\"", class = "rk8s_exec_error")
  expect_error(pod_exec(cl, "ns", "multi", "ls", container = "nope"),
               "no container \"nope\"", class = "rk8s_exec_error")
  expect_equal(pod_exec(cl, "ns", "multi", "ls", container = "sidecar")$exit_code,
               0L)
})

# ---- M14: session verbs, Kube accepted --------------------------------------

test_that("kube_exec and pod_exec accept a Kube session", {
  f <- local_fake_kubelet()
  k <- kube(client = fake_client(f), namespace = "ns")
  r <- kube_exec(k, "pod", c("echo", "hi"))
  expect_equal(r$stdout, "ran: echo hi\n")
  expect_equal(pod_exec(k, "ns", "pod", "ls")$exit_code, 0L)
  expect_equal(kube_exec(k, "pod", "ls", namespace = "ns", timeout = 5)$exit_code,
               0L)
  s <- pod_exec_open(k, "ns", "pod", "ls")
  expect_true(s$wait(5))
  pf <- pod_port_forward_open(k, "ns", "pod", ports = 8080)
  pf$close()
})

# ---- M6: kube_token() -------------------------------------------------------

test_that("kube_token makes exec work from a client-certificate session", {
  f <- local_fake_kubelet()
  cf <- pki("client"); kf <- pki("client-key")
  certk <- kube(client = ApiClient$new(Configuration$new(
    host = f$host, cert_file = cf, key_file = kf, ssl_ca_cert = f$ca)),
    namespace = "ns", field_manager = "me")

  expect_error(kube_exec(certk, "pod", "ls"), "kube_token\\(",
               class = "rk8s_config_error")
  if (curl_uses_schannel()) {
    # TokenRequest itself needs the client certificate, which Schannel can't use.
    expect_error(kube_token(certk, "debugger"), "CURL_SSL_BACKEND=openssl",
                 class = "rk8s_config_error")
    skip("Schannel cannot use client certificates")
  }

  kt <- kube_token(certk, "debugger", duration = 7200)
  expect_s3_class(kt, "Kube")
  expect_equal(kt$namespace, "ns")
  expect_equal(kt$field_manager, "me")
  cfg <- kt$client$configuration
  expect_equal(cfg$bearer_token(), "good-token")
  expect_equal(cfg$host, f$host)
  expect_equal(cfg$ssl_ca_cert, f$ca)
  expect_null(cfg$cert_file)
  expect_true(any(grepl("^TOKENREQUEST sa=ns/debugger exp=7200$", f$log())))

  expect_equal(kube_exec(kt, "pod", "ls")$exit_code, 0L)
})

test_that("kube_token() keeps the session's transport settings", {
  f <- local_fake_kubelet()
  cfg <- fake_client(f)$configuration
  cfg$timeout <- 12
  cfg$connect_timeout <- 2.5
  cfg$max_retries <- 1L
  k <- kube(client = ApiClient$new(cfg), namespace = "ns")
  kt <- kube_token(k, "debugger")
  new <- kt$client$configuration
  expect_equal(new$timeout, 12)
  expect_equal(new$connect_timeout, 2.5)
  expect_equal(new$max_retries, 1L)
  expect_equal(new$verify_ssl, cfg$verify_ssl)
})

# ---- m14: PodPortForwardSession errors --------------------------------------

test_that("port-forward errors reach on_error, write() and wait()", {
  f <- local_fake_kubelet()
  pf <- pod_port_forward_open(fake_client(f), "ns", "pod", ports = 9999)
  withr::defer(pf$close())
  seen <- NULL
  pf$on_error(function(port, msg) seen <<- c(port = port, msg = msg))
  deadline <- Sys.time() + 5
  while (is.null(seen) && Sys.time() < deadline) pf$pump(0.1)
  expect_equal(seen[["port"]], "9999")
  expect_match(seen[["msg"]], "connection refused")
  expect_error(pf$write(9999, "x"), "port 9999 failed: .*connection refused")

  # without a callback, wait() says why instead of a bare FALSE
  pf2 <- pod_port_forward_open(fake_client(f), "ns", "pod", ports = 9999)
  withr::defer(pf2$close())
  expect_warning(ok <- pf2$wait(1), "port 9999 failed: .*connection refused")
  expect_false(ok)
  expect_no_warning(pf2$wait(0.2))   # reported once
})

test_that("pod_port_forward_open checks the pod first", {
  f <- local_fake_kubelet()
  e <- tryCatch(pod_port_forward_open(fake_client(f), "ns", "missing", 80),
                error = function(e) e)
  expect_equal(e$exception$status, 404L)
  expect_error(pod_port_forward_open(fake_client(f), "ns", "done", 80),
               "is Succeeded", class = "rk8s_exec_error")
})

# ---- the kubectl-style bridge ----------------------------------------------

skip_if_no_bridge <- function() {
  # A bridge child process and local listeners; not on CRAN.
  skip_on_cran()
  skip_if_not_installed("callr")
  # The bridge runs in a child process that loads the *installed* rk8s.
  skip_if_not(callr::r(function() {
    requireNamespace("rk8s", quietly = TRUE) &&
      exists("pf_child_loop", envir = asNamespace("rk8s"))
  }), "installed rk8s predates the per-connection bridge")
}

roundtrip <- function(port, msg, wait = 5) {
  con <- socketConnection("127.0.0.1", port, blocking = TRUE,
                          open = "r+b", timeout = wait)
  on.exit(close(con))
  writeBin(charToRaw(msg), con)
  got <- raw(0)
  deadline <- Sys.time() + wait
  while (length(got) < nchar(msg) && Sys.time() < deadline) {
    chunk <- tryCatch(readBin(con, raw(), 64), error = function(e) NULL)
    if (is.null(chunk)) break
    if (!length(chunk)) Sys.sleep(0.05)   # EOF or nothing yet
    got <- c(got, chunk)
  }
  rawToChar(got)
}

test_that("pod_port_forward checks the pod and RBAC before starting", {
  skip_if_no_bridge()
  f <- local_fake_kubelet()
  e <- tryCatch(pod_port_forward(fake_client(f), "ns", "missing", 80),
                error = function(e) e)
  expect_equal(e$exception$status, 404L)

  withr::local_envvar(FAKE_SSAR_DENY = "1")
  f2 <- local_fake_kubelet()
  e2 <- tryCatch(pod_port_forward(fake_client(f2), "ns", "pod", 80),
                 error = function(e) e)
  expect_s3_class(e2, "rk8s_forbidden")
  expect_equal(e2$exception$status, 403L)
  expect_match(conditionMessage(e2), "pods/portforward")
})

test_that("a failed upstream connection does not kill the bridge (M7)", {
  skip_if_no_bridge()
  failfile <- withr::local_tempfile()
  withr::local_envvar(FAKE_PF_FAIL_FILE = failfile)
  f <- local_fake_kubelet()
  k <- kube(client = fake_client(f), namespace = "ns")

  fwd <- kube_port_forward(k, "pod", 8080)
  withr::defer(fwd$close())
  expect_equal(roundtrip(fwd$port, "first"), "FIRST")

  # upstream now refuses: that local connection is dropped and logged ...
  writeLines("x", failfile)
  expect_equal(roundtrip(fwd$port, "second", wait = 3), "")
  deadline <- Sys.time() + 5
  while (!any(grepl("could not open the upstream", fwd$log())) &&
         Sys.time() < deadline) Sys.sleep(0.1)
  expect_true(any(grepl("connection 2: could not open the upstream",
                        fwd$log())))
  # ... and the bridge keeps serving once the upstream recovers
  unlink(failfile)
  expect_true(fwd$process$is_alive())
  expect_equal(roundtrip(fwd$port, "third"), "THIRD")
  # each local connection opened its own WebSocket (the failed one too)
  expect_equal(sum(grepl("^REQUEST .*/portforward", f$log())), 3L)

  expect_invisible(fwd$close())
  expect_false(fwd$process$is_alive())
})

test_that("kube_port_forward takes \"LOCAL:REMOTE\"", {
  skip_if_no_bridge()
  f <- local_fake_kubelet()
  k <- kube(client = fake_client(f), namespace = "ns")
  local <- pick_free_port()
  fwd <- kube_port_forward(k, "pod", paste0(local, ":8080"))
  withr::defer(fwd$close())
  expect_equal(fwd$port, local)
  expect_equal(fwd$remote_port, 8080L)
  expect_equal(roundtrip(local, "abc"), "ABC")
  # the same local port again is refused up front
  expect_error(kube_port_forward(k, "pod", paste0(local, ":8080")),
               "already in use")
})

test_that("an early child exit reports the tail of its log (M8)", {
  skip_if_no_bridge()
  f <- local_fake_kubelet()
  local_mocked_bindings(.pod_port_forward_child = function(...) {
    message("child says: something specific went wrong")
    stop("boom")
  })
  expect_error(pod_port_forward(fake_client(f), "ns", "pod", 8080),
               "exited before binding.*something specific went wrong")
})

test_that("a garbage-collected bridge stops its child", {
  skip_if_no_bridge()
  f <- local_fake_kubelet()
  fwd <- pod_port_forward(fake_client(f), "ns", "pod", 8080)
  proc <- fwd$process
  withr::defer(if (proc$is_alive()) proc$kill())
  expect_true(proc$is_alive())
  rm(fwd)
  gc(); gc()
  deadline <- Sys.time() + 5
  while (proc$is_alive() && Sys.time() < deadline) Sys.sleep(0.1)
  expect_false(proc$is_alive())
})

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

test_that("the bridge listens on 127.0.0.1 only", {
  skip_if_no_bridge()
  f <- local_fake_kubelet()
  fwd <- pod_port_forward(fake_client(f), "ns", "pod", 8080)
  withr::defer(fwd$close())
  addrs <- listen_addresses(fwd$port)
  skip_if(is.null(addrs), "neither lsof nor ss is available")
  expect_equal(unique(addrs), "127.0.0.1")
  expect_equal(roundtrip(fwd$port, "still works"), "STILL WORKS")
  # a second connection right after the first one
  expect_equal(roundtrip(fwd$port, "again"), "AGAIN")
})

test_that("an idle bridged connection stays open until the client closes it", {
  skip_if_no_bridge()
  f <- local_fake_kubelet()
  fwd <- pod_port_forward(fake_client(f), "ns", "pod", 8080)
  withr::defer(fwd$close())
  con <- socketConnection("127.0.0.1", fwd$port, blocking = TRUE,
                          open = "r+b", timeout = 5)
  withr::defer(try(close(con), silent = TRUE))
  exchange <- function(msg) {
    writeBin(charToRaw(msg), con)
    got <- raw(0)
    deadline <- Sys.time() + 5
    while (length(got) < nchar(msg) && Sys.time() < deadline) {
      chunk <- tryCatch(readBin(con, raw(), 64), error = function(e) NULL)
      if (is.null(chunk)) break
      if (!length(chunk)) Sys.sleep(0.05)
      got <- c(got, chunk)
    }
    rawToChar(got)
  }
  expect_equal(exchange("first"), "FIRST")
  Sys.sleep(3)   # longer than the old 1.5s idle cut-off
  expect_equal(exchange("after a pause"), "AFTER A PAUSE")
  close(con)
  # The client closed: the bridge notices and serves the next connection.
  expect_equal(roundtrip(fwd$port, "next"), "NEXT")
})

test_that("back-to-back connections are all served, with no pause between", {
  skip_if_no_bridge()
  f <- local_fake_kubelet()
  fwd <- pod_port_forward(fake_client(f), "ns", "pod", 8080)
  withr::defer(fwd$close())
  got <- vapply(1:6, function(i) roundtrip(fwd$port, paste0("msg", i)), "")
  expect_equal(got, toupper(paste0("msg", 1:6)))
})

test_that("two connections open at the same time are both served", {
  skip_if_no_bridge()
  f <- local_fake_kubelet()
  fwd <- pod_port_forward(fake_client(f), "ns", "pod", 8080)
  withr::defer(fwd$close())
  open_con <- function() socketConnection("127.0.0.1", fwd$port, blocking = TRUE,
                                          open = "r+b", timeout = 5)
  a <- open_con()
  withr::defer(try(close(a), silent = TRUE))
  b <- open_con()
  withr::defer(try(close(b), silent = TRUE))
  read_n <- function(con, n) {
    got <- raw(0)
    deadline <- Sys.time() + 5
    while (length(got) < n && Sys.time() < deadline) {
      chunk <- tryCatch(readBin(con, raw(), n - length(got)), error = function(e) NULL)
      if (is.null(chunk)) break
      if (!length(chunk)) Sys.sleep(0.02)
      got <- c(got, chunk)
    }
    rawToChar(got)
  }
  # b is answered while a is still open and waiting, then a.
  writeBin(charToRaw("from b"), b)
  expect_equal(read_n(b, 6), "FROM B")
  writeBin(charToRaw("from a"), a)
  expect_equal(read_n(a, 6), "FROM A")
  expect_equal(sum(grepl("^REQUEST .*/portforward", f$log())), 2L)
})
