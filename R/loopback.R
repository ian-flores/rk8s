# R side of src/loopback.c: a non-blocking TCP listener, on 127.0.0.1 for
# pod_port_forward() and on every interface for the health server. Socket
# descriptors are integers. Failures are `rk8s_socket_error` conditions.
#
# Base R's socketSelect() and socketAccept() can't poll on Windows: they
# wait at least 0.2 s even with timeout = 0 (R_SocketWaitMultiple in
# src/modules/internet/Rsock.c), so code that polls uses these instead.

lb_call <- function(expr) {
  tryCatch(expr, error = function(e) {
    stop(rk8s_condition(conditionMessage(e), "rk8s_socket_error"))
  })
}

# Listen on 127.0.0.1:port, or on every interface with `any = TRUE` (0
# picks a free port): list(fd, port).
lb_listen <- function(port = 0L, any = FALSE) {
  r <- lb_call(.Call(rk8s_lb_listen, as.integer(port), isTRUE(any)))
  list(fd = r[[1]], port = r[[2]])
}

# The descriptor of a new connection, or NA if none arrived within
# `timeout_ms` milliseconds.
lb_accept <- function(fd, timeout_ms = 0L) {
  lb_call(.Call(rk8s_lb_accept, as.integer(fd), as.integer(timeout_ms)))
}

# Bytes that have arrived (raw(0) if none yet), or NULL once the peer has
# closed the connection.
lb_recv <- function(fd, max = 65536L) {
  lb_call(.Call(rk8s_lb_recv, as.integer(fd), as.integer(max)))
}

# Write what the socket takes now; returns the number of bytes written.
lb_send <- function(fd, data) {
  if (is.character(data)) data <- charToRaw(paste(data, collapse = ""))
  lb_call(.Call(rk8s_lb_send, as.integer(fd), data))
}

lb_close <- function(fd) {
  invisible(lb_call(.Call(rk8s_lb_close, as.integer(fd))))
}
