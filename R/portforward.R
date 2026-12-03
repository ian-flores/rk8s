# Port-forward over WebSocket - implements the v4.channel.k8s.io subprotocol
# for /api/v1/namespaces/{ns}/pods/{name}/portforward.
#
# Channel layout: ports are paired. For the i-th requested port (0-indexed):
#   * channel 2*i   = data    (bidirectional)
#   * channel 2*i+1 = error   (server -> client)
# The first frame on every channel from the kubelet contains a 2-byte
# little-endian port number. We swallow that and route subsequent frames as
# raw bytes on the corresponding port.
#
# Reference:
#   client-go: tools/portforward/portforward.go
#   kubelet: pkg/kubelet/cri/streaming/portforward/websocket.go
#   Python: kubernetes.stream.ws_client.PortForward

#' Open a port-forward session to a pod
#'
#' Checks that the pod exists and is running (one `GET` through the
#' [ApiClient], so a missing pod raises the API server's 404), then opens a
#' WebSocket to `/api/v1/namespaces/{ns}/pods/{name}/portforward` and returns
#' a [PodPortForwardSession]. Unlike `kubectl port-forward`, this does
#' **not** stand up a local TCP listener (see [pod_port_forward()] for that);
#' instead it exposes a programmatic `write(port, bytes)` /
#' `on_data(port, fn)` API, the direct mapping of the WebSocket protocol.
#'
#' Requires the `nanonext` package. TLS verification works as described for
#' [pod_exec_open()]; see [pod_exec()] for which authentication methods work.
#'
#' @param client An [ApiClient] or a `Kube` session from [kube()].
#' @param namespace,name Pod coordinates.
#' @param ports Integer vector of remote ports to forward (e.g. `c(80, 443)`).
#' @return A [PodPortForwardSession].
#' @examples
#' \dontrun{
#' k <- kube()
#' pf <- pod_port_forward_open(k, "default", "nginx-abc", ports = 80)
#' pf$on_data(80, function(b) cat(rawToChar(b)))
#' pf$on_error(function(port, msg) message("port ", port, ": ", msg))
#' pf$write(80, charToRaw("GET / HTTP/1.1\r\nHost: x\r\nConnection: close\r\n\r\n"))
#' pf$wait(timeout = 5)
#' pf$close()
#' }
#' @export
pod_port_forward_open <- function(client, namespace, name, ports) {
  PodPortForwardSession$new(client, namespace, name, ports)
}

#' Forward a pod port to a local TCP listener (kubectl-style)
#'
#' Stands up a local TCP listener on the loopback interface (`127.0.0.1`
#' only, like kubectl; other hosts cannot connect) in a `callr` child
#' process and bridges every accepted connection to a port on a pod. Each
#' local connection gets its own port-forward WebSocket, so one failed
#' upstream connection (pod restarting, remote port closed, token rejected)
#' only drops that local connection: the failure is written to the bridge's
#' log (`$log()`) and the bridge keeps accepting. Connections are served
#' at the same time (a browser's parallel requests work), and each stays
#' open, however long it is idle, until the local client closes it or the
#' pod side fails. The listener is a small piece of C code in rk8s, since
#' R itself can only listen on every interface. Returns once the listener is up; the bridge lives until
#' you call `$close()` (or the bridge object is garbage collected, or R
#' exits).
#' [kube_port_forward()] is the same call on a `Kube` session.
#'
#' Before starting the child, the pod is fetched (a missing pod raises the
#' API server's 404, a forbidden one its 403) and, when the cluster allows
#' it, a `SelfSubjectAccessReview` checks that you may `create`
#' `pods/portforward`.
#'
#' @section Credentials in the child process:
#' The child receives a snapshot of the current bearer token. If the
#' kubeconfig user gets its token from an exec plugin, a token file or an
#' OIDC auth-provider, the child re-evaluates it for every new local
#' connection (falling back to the snapshot if that fails), so long-lived
#' bridges survive token rotation. A static token, or a session from
#' [kube_token()], is used as is and stops working when it expires.
#'
#' @param client An [ApiClient] or a `Kube` session from [kube()].
#' @param namespace,name Pod coordinates.
#' @param remote_port Pod-side port to connect to.
#' @param local_port Local port to bind. `0` (default) picks a random
#'   ephemeral port; the chosen port is exposed as `$port` on the result.
#' @return A `PortForwardBridge` with fields `port` (the local port),
#'   `remote_port`, `process` (the `callr` background handle) and
#'   `log_path`, and methods `$log(n = 20)` (last lines of the child's log)
#'   and `$close()` (stops the child; returns invisibly).
#' @examples
#' \dontrun{
#' k <- kube()
#' fwd <- pod_port_forward(k, "default", "nginx-abc", remote_port = 80)
#' httr2::request(paste0("http://127.0.0.1:", fwd$port)) |> httr2::req_perform()
#' fwd$log()
#' fwd$close()
#' }
#' @export
pod_port_forward <- function(client, namespace, name, remote_port,
                              local_port = 0) {
  if (!requireNamespace("nanonext", quietly = TRUE)) {
    stop("pod_port_forward() requires the `nanonext` package.", call. = FALSE)
  }
  if (!requireNamespace("callr", quietly = TRUE)) {
    stop("pod_port_forward() requires the `callr` package.", call. = FALSE)
  }
  client <- as_api_client(client)
  check_pod_coords(namespace, name)
  remote_port <- check_ports(remote_port, one = TRUE)
  local_port <- check_ports(local_port, one = TRUE, zero_ok = TRUE)
  cfg <- client$configuration

  # Fail here, with the real reason, rather than in the child: configuration
  # problems (no network), then the pod, then RBAC on the subresource.
  invisible(ws_plan(cfg, "/"))
  check_pod_ready(client, namespace, name, what = "port-forward")
  check_subresource_access(client, namespace, name, "portforward")

  # A port taken by something else is reported here rather than in the
  # child. With local_port = 0 the child binds a free port itself and
  # reports it, so there is no window in which another process can take it.
  if (local_port != 0L && !loopback_port_free(local_port)) {
    stop("local port ", local_port, " is already in use; pick another ",
         "`local_port`, or 0 for a random one.", call. = FALSE)
  }

  log_path <- tempfile("rk8s-pf-", fileext = ".log")
  proc <- callr::r_bg(
    func = .pod_port_forward_child,
    args = list(cfg_list = config_to_list(cfg), token = cfg$bearer_token(),
                namespace = namespace, name = name,
                remote_port = remote_port, local_port = local_port),
    supervise = TRUE,
    stdout = log_path,
    stderr = "2>&1"
  )
  stop_child <- function() {
    if (inherits(proc, "process") && proc$is_alive()) {
      tryCatch(proc$kill(), error = function(e) NULL)
    }
    invisible(NULL)
  }
  # A bridge that is dropped without $close() stops its child when the
  # bridge is garbage collected (or when R exits).
  guard <- new.env(parent = emptyenv())
  reg.finalizer(guard, function(e) stop_child(), onexit = TRUE)

  # Wait for the child to report its listener (it logs the line once the
  # port is bound), so the caller can connect immediately. Bail out fast if
  # the child died.
  deadline <- Sys.time() + 10
  want <- if (local_port == 0L) "a free port" else local_port
  repeat {
    hit <- grep(" listening on 127\\.0\\.0\\.1:[0-9]+ ", log_tail(log_path, 50),
                value = TRUE)
    if (length(hit)) {
      port <- as.integer(sub("^.* listening on 127\\.0\\.0\\.1:([0-9]+) .*$",
                             "\\1", hit[1]))
      break
    }
    if (!proc$is_alive()) {
      stop("port-forward child exited before binding 127.0.0.1:", want,
           ". Last lines of its log (", log_path, "):\n",
           paste(log_tail(log_path, 20), collapse = "\n"), call. = FALSE)
    }
    if (Sys.time() > deadline) {
      stop_child()
      stop("Timed out waiting for local port-forward listener on ", want,
           ". Last lines of its log (", log_path, "):\n",
           paste(log_tail(log_path, 20), collapse = "\n"), call. = FALSE)
    }
    Sys.sleep(0.05)
  }

  structure(
    list(
      port = port,
      remote_port = remote_port,
      process = proc,
      log_path = log_path,
      log = function(n = 20) log_tail(log_path, n),
      close = stop_child,
      .guard = guard
    ),
    class = "PortForwardBridge"
  )
}

#' Forward a pod port to a local port (session verb)
#'
#' The `Kube`-session form of [pod_port_forward()], with the namespace
#' defaulting to the session's. `ports` takes one mapping, either a remote
#' port (`80`, bound to a random local port) or a kubectl-style
#' `"LOCAL:REMOTE"` string (`"8080:80"`). Call it again for more ports.
#'
#' @param k A `Kube` session from [kube()] or [kube_token()].
#' @param pod Pod name.
#' @param ports A remote port number, or a `"LOCAL:REMOTE"` string.
#' @param namespace Namespace of the pod (default: the session's).
#' @param ... Passed to [pod_port_forward()] (e.g. `local_port`).
#' @inherit pod_port_forward return
#' @inheritSection pod_port_forward Credentials in the child process
#' @examples
#' \dontrun{
#' k <- kube()
#' fwd <- kube_port_forward(k, "nginx-abc", "8080:80")
#' readLines(url("http://127.0.0.1:8080/"))
#' fwd$close()
#' }
#' @export
kube_port_forward <- function(k, pod, ports, namespace = k$namespace, ...) {
  if (!inherits(k, "Kube")) {
    stop("`k` must be a Kube session from kube().", call. = FALSE)
  }
  if (missing(ports) || length(ports) != 1L) {
    stop("`ports` must be one port mapping: a remote port (80) or ",
         "\"LOCAL:REMOTE\" (\"8080:80\"). Call kube_port_forward() once per ",
         "port.", call. = FALSE)
  }
  if (is.character(ports) && grepl(":", ports, fixed = TRUE)) {
    parts <- strsplit(ports, ":", fixed = TRUE)[[1]]
    if (length(parts) != 2L) {
      stop("`ports` must look like \"8080:80\", not \"", ports, "\".",
           call. = FALSE)
    }
    local <- if (nzchar(parts[1])) parts[1] else 0L
    return(pod_port_forward(k, namespace, pod, remote_port = parts[2],
                            local_port = local, ...))
  }
  pod_port_forward(k, namespace, pod, remote_port = ports, ...)
}

#' @export
print.PortForwardBridge <- function(x, ...) {
  alive <- inherits(x$process, "process") && x$process$is_alive()
  cat(sprintf("<PortForwardBridge> 127.0.0.1:%d -> pod:%d (%s)\n",
              x$port, x$remote_port, if (alive) "running" else "stopped"))
  cat("  log:", x$log_path, "\n")
  invisible(x)
}

# Validate port numbers: integers in 1..65535 (0 too when `zero_ok`).
check_ports <- function(ports, one = FALSE, zero_ok = FALSE) {
  arg <- deparse(substitute(ports))
  p <- suppressWarnings(as.integer(ports))
  lo <- if (zero_ok) 0L else 1L
  if (length(p) == 0L || anyNA(p) || any(p < lo | p > 65535L) ||
        (is.numeric(ports) && any(p != ports)) || (one && length(p) != 1L)) {
    stop("`", arg, "` must be ", if (one) "a port number" else "port numbers",
         " between ", lo, " and 65535, not ",
         paste(format(ports), collapse = ", "), ".", call. = FALSE)
  }
  p
}

# Best-effort RBAC check with a SelfSubjectAccessReview (allowed for every
# authenticated user by default). Only a definite "denied" is an error; if
# the review itself fails, the port-forward is attempted anyway.
check_subresource_access <- function(client, namespace, name, subresource) {
  res <- tryCatch(
    client$call_api(
      "/apis/authorization.k8s.io/v1/selfsubjectaccessreviews",
      method = "POST",
      body = list(
        apiVersion = "authorization.k8s.io/v1",
        kind = "SelfSubjectAccessReview",
        spec = list(resourceAttributes = list(
          namespace = namespace, verb = "create", resource = "pods",
          subresource = subresource, name = name)))),
    error = function(e) NULL)
  if (!is.null(res) && identical(res$status$allowed, FALSE)) {
    msg <- sprintf(
      "pods \"%s\" is forbidden: cannot create resource \"pods/%s\" in namespace \"%s\"%s",
      name, subresource, namespace,
      if (!is.null(res$status$reason)) paste0(" (", res$status$reason, ")")
      else "")
    body <- as.character(jsonlite::toJSON(list(
      kind = "Status", apiVersion = "v1", status = "Failure", message = msg,
      reason = "Forbidden", code = 403L), auto_unbox = TRUE))
    stream_abort(c("rk8s_http_403", "rk8s_forbidden", "rk8s_api_error"),
      "Kubernetes API error (403 Forbidden): ", msg,
      .fields = list(status = 403L, reason = "Forbidden", body = body,
                     path = sprintf("/api/v1/namespaces/%s/pods/%s/%s",
                                    namespace, name, subresource),
                     exception = ApiException$new(status = 403L,
                                                  reason = "Forbidden",
                                                  body = body)))
  }
  invisible(TRUE)
}

log_tail <- function(path, n = 20) {
  lines <- tryCatch(readLines(path, warn = FALSE), error = function(e) character())
  if (!length(lines)) return("(log is empty)")
  utils::tail(lines, n)
}

# Pick an ephemeral port that's currently free, on every interface (for
# serverSocket() users such as the health server) and on 127.0.0.1. Tries a
# few random picks before giving up.
pick_free_port <- function(retries = 50) {
  for (i in seq_len(retries)) {
    p <- sample(49152:65535, 1)
    fd <- tryCatch(serverSocket(p), error = function(e) NULL)
    if (!is.null(fd)) {
      close.connection(fd)
      if (loopback_port_free(p)) return(p)
    }
  }
  stop("Could not allocate a local port for port-forward", call. = FALSE)
}

# Can a listener bind 127.0.0.1:port right now? Binds and releases at once.
# (serverSocket() binds every interface, and on macOS that succeeds even
# while another process listens on 127.0.0.1.)
loopback_port_free <- function(port) {
  l <- tryCatch(lb_listen(port), rk8s_socket_error = function(e) NULL)
  if (is.null(l)) return(FALSE)
  lb_close(l$fd)
  TRUE
}

# Runs in the callr child process. callr ships only this function's body
# (rk8s's private bindings are not in scope), so it just hands over to the
# real loop. `getFromNamespace` is the CRAN-friendly way to reach an
# unexported binding (`:::` in package code triggers a check note).
.pod_port_forward_child <- function(cfg_list, token, namespace, name,
                                      remote_port, local_port) {
  loop <- utils::getFromNamespace("pf_child_loop", "rk8s")
  loop(cfg_list, token, namespace, name, remote_port, local_port)
}

pf_log <- function(...) {
  message(format(Sys.time(), "%Y-%m-%d %H:%M:%OS3"), " ", ...)
}

# Listens on 127.0.0.1 only (src/loopback.c: base R's serverSocket() binds
# every interface, which would let other hosts reach the pod with the user's
# credentials) and bridges every accepted connection to the pod over its
# own port-forward WebSocket. Connections are served at the same time, from
# one loop. A connection ends when the local client closes it or the pod
# side fails; an idle one stays open. A failed upstream is logged and only
# that local connection is dropped.
pf_child_loop <- function(cfg_list, token, namespace, name, remote_port,
                          local_port) {
  base <- config_from_list(cfg_list)
  refreshable <- !is.null(base$exec) || !is.null(base$token_file) ||
    !is.null(base$auth_provider)
  conn_client <- function() {
    tok <- token
    if (refreshable) {
      tok <- tryCatch(base$bearer_token(), error = function(e) {
        pf_log("token refresh failed (", conditionMessage(e),
               "); using the token snapshot")
        token
      }) %||% token
    }
    cfg <- Configuration$new(
      host = base$host,
      api_key = if (!is.null(tok)) list(authorization = paste("Bearer", tok))
                else list(),
      ssl_ca_cert = base$ssl_ca_cert,
      verify_ssl = isTRUE(base$verify_ssl))
    ApiClient$new(cfg)
  }

  srv <- lb_listen(local_port)
  on.exit(try(lb_close(srv$fd), silent = TRUE), add = TRUE)
  pf_log("listening on 127.0.0.1:", srv$port, " -> pod ", namespace, "/",
         name, ":", remote_port)

  conns <- list()
  n <- 0L
  repeat {
    # Wait for a new connection only while there is nothing else to do.
    fd <- lb_accept(srv$fd, if (length(conns)) 0L else 50L)
    if (!is.na(fd)) {
      n <- n + 1L
      conn <- pf_open_conn(fd, n, conn_client, namespace, name, remote_port)
      if (!is.null(conn)) conns[[as.character(n)]] <- conn
    }
    busy <- FALSE
    for (id in names(conns)) {
      step <- tryCatch(pf_step_conn(conns[[id]], remote_port),
                       error = function(e) {
                         pf_log("connection ", id, ": ", conditionMessage(e))
                         "closed"
                       })
      if (identical(step, "closed")) {
        pf_close_conn(conns[[id]])
        conns[[id]] <- NULL
      } else if (identical(step, "busy")) {
        busy <- TRUE
      }
    }
    if (length(conns) && !busy) Sys.sleep(0.002)
  }
}

# One local connection: its socket, its pod session, and the pod's bytes
# not yet written to the socket.
pf_open_conn <- function(fd, n, conn_client, namespace, name, remote_port) {
  session <- tryCatch(
    PodPortForwardSession$new(conn_client(), namespace, name, remote_port,
                              check_pod = FALSE),
    error = function(e) {
      pf_log("connection ", n, ": could not open the upstream stream: ",
             conditionMessage(e))
      NULL
    })
  if (is.null(session)) {
    try(lb_close(fd), silent = TRUE)
    return(NULL)
  }
  conn <- new.env(parent = emptyenv())
  conn$fd <- fd
  conn$n <- n
  conn$session <- session
  conn$out <- raw(0)
  session$on_data(remote_port, function(b) conn$out <- c(conn$out, b))
  conn
}

# Move bytes both ways without blocking. Returns "closed" when the
# connection is over, "busy" if bytes moved, "idle" otherwise.
pf_step_conn <- function(conn, remote_port) {
  conn$session$pump(0)
  pod_done <- conn$session$is_closed() || !is.na(conn$session$errors[[1]])
  moved <- FALSE
  if (length(conn$out)) {
    sent <- lb_send(conn$fd, conn$out)
    if (sent > 0L) {
      conn$out <- if (sent < length(conn$out)) conn$out[-seq_len(sent)] else raw(0)
      moved <- TRUE
    }
  }
  # The pod side is gone: close once what it sent has been written.
  if (pod_done && !length(conn$out)) return("closed")
  chunk <- lb_recv(conn$fd)
  if (is.null(chunk)) return("closed")         # the local client closed
  if (length(chunk)) {
    conn$session$write(remote_port, chunk)
    moved <- TRUE
  }
  if (moved) "busy" else "idle"
}

pf_close_conn <- function(conn) {
  err <- conn$session$errors[[1]]
  if (!is.na(err)) pf_log("connection ", conn$n, ": pod reported: ", err)
  try(conn$session$close(), silent = TRUE)
  try(lb_close(conn$fd), silent = TRUE)
}

#' Pod port-forward session
#'
#' Returned by [pod_port_forward_open()]. Holds an open WebSocket and routes
#' bytes between the user and the per-port data channels.
#'
#' @export
PodPortForwardSession <- R6::R6Class(
  "PodPortForwardSession",
  public = list(
    #' @field ports Forwarded remote ports (integer vector).
    ports = integer(),
    #' @field errors Per-port error strings populated from the kubelet's
    #'   error channels. `errors[[as.character(port)]]` is `NA` until set.
    errors = NULL,

    #' @description Construct. Usually you call [pod_port_forward_open()].
    #' @param client An [ApiClient] or a `Kube` session.
    #' @param namespace,name,ports See [pod_port_forward_open()].
    #' @param check_pod Fetch the pod first so a missing or stopped pod
    #'   raises a clear error (default `TRUE`).
    initialize = function(client, namespace, name, ports, check_pod = TRUE) {
      client <- as_api_client(client)
      check_pod_coords(namespace, name)
      ports <- check_ports(ports)
      self$ports <- ports
      self$errors <- stats::setNames(
        as.list(rep(NA_character_, length(ports))), as.character(ports))
      private$client <- client
      private$cb <- list()
      private$first_seen <- rep(FALSE, 2L * length(ports))
      private$closed <- FALSE
      private$reported <- character()
      private$ws <- private$open(namespace, name, ports, check_pod)
    },

    #' @description Register a callback fired when the kubelet reports an
    #'   error for a port (for example, nothing listens on the remote port).
    #'   Without one, `wait()` turns unreported errors into a warning.
    #' @param fn `function(port, message)`.
    on_error = function(fn) { private$cb_error <- fn; invisible(self) },

    #' @description Register a per-port data callback.
    #' @param port Remote port (must have been requested at open time).
    #' @param fn `function(raw)` called with each chunk received.
    on_data = function(port, fn) {
      key <- as.character(port)
      if (!key %in% names(self$errors)) {
        stop("Port ", port, " was not requested for forwarding.", call. = FALSE)
      }
      private$cb[[key]] <- fn
      invisible(self)
    },

    #' @description Send bytes to a remote port.
    #' @param port Remote port.
    #' @param data Character or raw vector.
    write = function(port, data) {
      idx <- match(as.integer(port), self$ports)
      if (is.na(idx)) stop("Port ", port, " was not requested.", call. = FALSE)
      err <- self$errors[[idx]]
      if (!is.na(err)) {
        stop("port-forward to port ", port, " failed: ", err, call. = FALSE)
      }
      if (is.character(data)) data <- charToRaw(paste(data, collapse = ""))
      ch <- as.raw(2L * (idx - 1L))     # data channel
      private$ws$send(c(ch, data))
      invisible(self)
    },

    #' @description Close the WebSocket.
    close = function() {
      if (!isTRUE(private$closed)) {
        private$closed <- TRUE
        try(private$ws$close(), silent = TRUE)
      }
      invisible(self)
    },

    #' @description `TRUE` once the WebSocket has closed (either side).
    is_closed = function() isTRUE(private$closed),

    #' @description Dispatch frames that arrive within `timeout` seconds to
    #'   the `on_data()` callbacks.
    #' @param timeout Seconds to wait for a frame (default 0, i.e. ~1 ms).
    #' @return `TRUE` while the session is open, invisibly.
    pump = function(timeout = 0) {
      if (isTRUE(private$closed)) return(invisible(FALSE))
      frame <- private$ws$recv(timeout)
      while (!is.null(frame)) {
        private$handle_frame(frame)
        frame <- private$ws$recv(0)
      }
      if (private$ws$is_closed()) private$closed <- TRUE
      invisible(!isTRUE(private$closed))
    },

    #' @description Block until the WebSocket closes or `timeout` elapses,
    #'   dispatching frames in the meantime. Errors the kubelet reported for
    #'   a port, and not handled by an `on_error()` callback, are raised as a
    #'   warning so a dead port does not fail silently.
    #' @param timeout Seconds.
    #' @return `TRUE` if the session ended naturally; `FALSE` on timeout.
    wait = function(timeout = 60) {
      deadline <- Sys.time() + timeout
      while (!isTRUE(private$closed)) {
        left <- as.numeric(difftime(deadline, Sys.time(), units = "secs"))
        if (left <= 0) break
        self$pump(min(0.1, left))
      }
      errs <- unlist(self$errors)
      errs <- errs[!is.na(errs) & !names(errs) %in% private$reported]
      if (length(errs) && is.null(private$cb_error)) {
        private$reported <- c(private$reported, names(errs))
        warning(paste0("port-forward to port ", names(errs), " failed: ", errs,
                       collapse = "\n"), call. = FALSE)
      }
      isTRUE(private$closed)
    }
  ),

  private = list(
    client = NULL,
    ws = NULL,
    cb = NULL,
    first_seen = NULL,    # logical[2*nports]; TRUE once the leading 2-byte
                          # port-number frame has been consumed.
    closed = FALSE,
    cb_error = NULL,
    reported = NULL,      # ports whose error wait() has already warned about

    open = function(namespace, name, ports, check_pod) {
      cfg <- private$client$configuration
      path <- sprintf("/api/v1/namespaces/%s/pods/%s/portforward",
                      path_segment(namespace, "namespace"), path_segment(name))
      ws_plan(cfg, path)
      if (isTRUE(check_pod)) {
        check_pod_ready(private$client, namespace, name, what = "port-forward")
      }
      ws_connect(cfg, path, sprintf("ports=%d", ports))
    },

    handle_frame = function(data) {
      if (!is.raw(data) || length(data) == 0) return()
      ch <- as.integer(data[1])
      payload <- if (length(data) > 1) data[-1] else raw(0)

      # The kubelet's first frame on every channel is the 2-byte LE port
      # number - used by the client to validate. Swallow it.
      ch_idx <- ch + 1L
      if (ch_idx > length(private$first_seen)) return()
      if (!isTRUE(private$first_seen[ch_idx])) {
        private$first_seen[ch_idx] <- TRUE
        return()
      }

      port_idx <- (ch %/% 2L) + 1L
      if (port_idx > length(self$ports)) return()
      port <- self$ports[port_idx]
      key <- as.character(port)

      if (ch %% 2L == 0L) {
        # Data channel
        cb <- private$cb[[key]]
        if (!is.null(cb)) cb(payload)
      } else {
        # Error channel: one-shot string (typically "unable to do port forwarding")
        msg <- rawToChar(payload)
        self$errors[[key]] <- msg
        cb <- private$cb_error; if (!is.null(cb)) cb(port, msg)
      }
    }
  )
)
