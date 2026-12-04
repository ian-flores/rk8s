# The loopback listener in src/loopback.c (used by pod_port_forward()).

connect_to <- function(port) {
  socketConnection("127.0.0.1", port, blocking = TRUE, open = "r+b", timeout = 3)
}

test_that("lb_listen binds 127.0.0.1, picks a port for 0, and refuses a taken one", {
  l <- lb_listen(0L)
  withr::defer(lb_close(l$fd))
  expect_true(l$port > 0L)
  expect_false(loopback_port_free(l$port))
  e <- tryCatch(lb_listen(l$port), error = function(e) e)
  expect_s3_class(e, "rk8s_socket_error")
  expect_match(conditionMessage(e), "cannot listen on 127.0.0.1")
  expect_error(lb_listen(70000L), class = "rk8s_socket_error")
})

test_that("lb_listen(any = TRUE) listens on every interface", {
  # The health server uses it: the kubelet probes the pod IP.
  l <- lb_listen(0L, any = TRUE)
  withr::defer(lb_close(l$fd))
  addrs <- listen_addresses(l$port)
  skip_if(is.null(addrs), "neither lsof nor ss is available")
  expect_true(all(addrs %in% c("*", "0.0.0.0")), label = paste(addrs, collapse = ","))
  con <- connect_to(l$port)
  close(con)
})

test_that("lb_accept waits at most its timeout and returns NA without a client", {
  l <- lb_listen(0L)
  withr::defer(lb_close(l$fd))
  t0 <- Sys.time()
  expect_true(is.na(lb_accept(l$fd, 200L)))
  took <- as.numeric(difftime(Sys.time(), t0, units = "secs"))
  expect_gte(took, 0.15)
  expect_lt(took, 2)
  expect_true(is.na(lb_accept(l$fd, 0L)))
})

test_that("bytes go both ways; recv is raw(0) when idle and NULL at EOF", {
  l <- lb_listen(0L)
  withr::defer(lb_close(l$fd))
  client <- connect_to(l$port)
  fd <- lb_accept(l$fd, 2000L)
  expect_false(is.na(fd))
  withr::defer(lb_close(fd))
  expect_identical(lb_recv(fd), raw(0))          # nothing sent yet
  writeBin(charToRaw("hello"), client)
  got <- raw(0)
  deadline <- Sys.time() + 3
  while (length(got) < 5 && Sys.time() < deadline) got <- c(got, lb_recv(fd))
  expect_equal(rawToChar(got), "hello")
  expect_equal(lb_send(fd, charToRaw("world")), 5L)
  expect_equal(rawToChar(readBin(client, raw(), 5)), "world")
  close(client)
  res <- raw(0)
  deadline <- Sys.time() + 3
  while (identical(res, raw(0)) && Sys.time() < deadline) {
    res <- lb_recv(fd)
    Sys.sleep(0.01)
  }
  expect_null(res)
})

test_that("a closed descriptor is a classed error, not a crash", {
  l <- lb_listen(0L)
  client <- connect_to(l$port)
  withr::defer(close(client))
  fd <- lb_accept(l$fd, 2000L)
  lb_close(fd)
  lb_close(l$fd)
  expect_error(lb_recv(fd), class = "rk8s_socket_error")
  expect_error(lb_send(fd, charToRaw("x")), class = "rk8s_socket_error")
  expect_error(lb_accept(-1L, 0L), "invalid socket descriptor",
               class = "rk8s_socket_error")
})
