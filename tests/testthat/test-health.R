# Issue GET requests without blocking, servicing `serve()` until they finish
# (the server only answers when its owner polls it).
probe <- function(port, paths, serve, budget = 5) {
  pool <- curl::new_pool()
  out <- list()
  for (p in paths) local({
    p <- p
    curl::curl_fetch_multi(
      sprintf("http://127.0.0.1:%d%s", port, p),
      done = function(res) out[[p]] <<- list(status = res$status_code,
                                             body = rawToChar(res$content)),
      fail = function(msg) out[[p]] <<- list(status = NA, body = msg),
      pool = pool)
  })
  t0 <- Sys.time()
  while (length(out) < length(paths) && Sys.time() - t0 < budget) {
    curl::multi_run(timeout = 0.05, pool = pool)
    serve()
  }
  out
}

test_that("the health server answers /healthz, /readyz and 404", {
  port <- pick_free_port()
  h <- HealthServer$new(port)
  withr::defer(h$close())
  ready <- FALSE
  r <- probe(port, c("/healthz", "/readyz", "/other"), function() h$poll(ready))
  expect_equal(r[["/healthz"]], list(status = 200L, body = "ok\n"))
  expect_equal(r[["/readyz"]]$status, 503L)
  expect_equal(r[["/other"]]$status, 404L)

  ready <- TRUE
  expect_equal(probe(port, "/readyz", function() h$poll(ready))[["/readyz"]]$status, 200L)
  # Nothing pending: poll must not wait (in particular not on the 2s accept
  # timeout). The bound is loose because CI runners, Windows especially,
  # are slow to schedule.
  t0 <- Sys.time(); h$poll(TRUE)
  idle <- as.numeric(difftime(Sys.time(), t0, units = "secs"))
  expect_lt(idle, 1, label = sprintf("idle poll took %.3fs", idle))
})

test_that("a manager is ready once started, and probes are answered from step()", {
  f <- local_fake_api(pods = "a")
  mgr <- Manager$new(kube(client = f$client, namespace = "default"))
  mgr$controller("pods", namespace = "default", reconcile = function(req) NULL)
  port <- pick_free_port()
  mgr$serve_health(port)
  withr::defer(mgr$close())
  # Before start(): answered, but not ready. (step() would start the
  # manager, so turn only the probe responder here.)
  poll_health <- mgr$.__enclos_env__$private$poll_health
  expect_equal(probe(port, "/readyz", function() poll_health())[["/readyz"]]$status, 503L)
  mgr$start()
  r <- probe(port, c("/readyz", "/healthz"), function() mgr$step(0.05))
  expect_equal(r[["/readyz"]]$status, 200L)
  expect_equal(r[["/healthz"]]$status, 200L)
})

hold_lease <- function(f, holder = "someone-else") {
  f$client$call_api(
    "/apis/coordination.k8s.io/v1/namespaces/default/leases", "POST",
    body = list(apiVersion = "coordination.k8s.io/v1", kind = "Lease",
                metadata = list(name = "standby-test", namespace = "default"),
                spec = list(holderIdentity = holder, leaseDurationSeconds = 600L,
                            renewTime = format(Sys.time(), "%Y-%m-%dT%H:%M:%OS6Z",
                                               tz = "UTC"))))
}

test_that("run_as_leader() calls on_wait instead of sleeping while it waits", {
  skip_if_not_installed("callr")
  f <- local_fake_api()
  hold_lease(f)
  waits <- numeric()
  res <- tryCatch(
    run_as_leader(f$client, "standby-test", "default", "me",
                  on_started_leading = function(leader) stop("should not lead"),
                  lease_duration_seconds = 3, renew_deadline_seconds = 2,
                  retry_period_seconds = 1,
                  on_wait = function(s) {
                    waits <<- c(waits, s)
                    if (length(waits) >= 2) stop("enough")
                  }),
    error = function(e) conditionMessage(e))
  expect_equal(res, "enough")
  expect_length(waits, 2)
  expect_true(all(waits > 0 & waits <= 1.5))
})

test_that("a standby manager answers probes and still honours stop_seconds", {
  skip_if_not_installed("callr")
  f <- local_fake_api(pods = "a")
  hold_lease(f)
  port <- pick_free_port()
  log <- withr::local_tempfile()
  # Probe from another process while run() blocks this one.
  prober <- callr::r_bg(function(port, log) {
    for (i in 1:40) {
      Sys.sleep(0.1)
      st <- tryCatch(curl::curl_fetch_memory(
        sprintf("http://127.0.0.1:%d/readyz", port))$status_code,
        error = function(e) NA)
      cat(st, "\n", file = log, append = TRUE)
    }
  }, args = list(port = port, log = log))
  withr::defer(prober$kill())

  mgr <- Manager$new(kube(client = f$client, namespace = "default"))
  calls <- 0
  mgr$controller("pods", namespace = "default",
                 reconcile = function(req) { calls <<- calls + 1; NULL })
  t0 <- Sys.time()
  mgr$run(stop_seconds = 2.5, leader_election = "standby-test",
          lease_namespace = "default", identity = "me", health_port = port,
          lease_duration_seconds = 3, renew_deadline_seconds = 2,
          retry_period_seconds = 1)
  expect_lt(as.numeric(difftime(Sys.time(), t0, units = "secs")), 5)
  expect_equal(calls, 0)                       # never became leader
  statuses <- trimws(readLines(log))
  expect_true("200" %in% statuses)             # answered while on standby
})

test_that("a client that connects and sends nothing does not stall poll()", {
  port <- pick_free_port()
  h <- HealthServer$new(port)
  withr::defer(h$close())
  silent <- socketConnection("127.0.0.1", port, blocking = TRUE, open = "r+b")
  withr::defer(close(silent))
  t0 <- Sys.time()
  for (i in 1:5) h$poll(TRUE)
  took <- as.numeric(difftime(Sys.time(), t0, units = "secs"))
  expect_lt(took, 0.5, label = sprintf("5 polls took %.2fs", took))
  # Real probes are still answered while the silent client hangs around,
  # and the silent one is dropped after request_timeout (2s).
  r <- probe(port, "/healthz", function() h$poll(TRUE))
  expect_equal(r[["/healthz"]]$status, 200L)
  Sys.sleep(2.2)
  h$poll(TRUE)
  expect_length(h$.__enclos_env__$private$pending, 0L)
})

test_that("a request head that arrives in pieces is answered", {
  port <- pick_free_port()
  h <- HealthServer$new(port)
  withr::defer(h$close())
  con <- socketConnection("127.0.0.1", port, blocking = TRUE, open = "r+b",
                          timeout = 3)
  withr::defer(close(con))
  writeBin(charToRaw("GET /readyz HTTP/1.1\r\nHost: x\r\n"), con)
  h$poll(FALSE)
  writeBin(charToRaw("\r\n"), con)
  deadline <- Sys.time() + 3
  while (h$poll(FALSE) == 0L && Sys.time() < deadline) Sys.sleep(0.02)
  expect_match(readLines(con, n = 1), "^HTTP/1.1 503")
})
