# Pod exec/attach over WebSocket - implements the v5.channel.k8s.io and
# v4.channel.k8s.io subprotocols (v5 adds channel 255 for closing a stream).
#
# Each WS binary frame from the server is prefixed with a 1-byte channel id:
#   0 = stdin   (client -> server)
#   1 = stdout  (server -> client)
#   2 = stderr  (server -> client)
#   3 = error   (server -> client; metav1.Status JSON when exec fails)
#   4 = resize  (client -> server; TTY only; payload is JSON {Width,Height})
#
# Reference:
#   https://github.com/kubernetes/kubernetes/blob/master/pkg/kubelet/cri/streaming/remotecommand/websocket.go
#   client-go: tools/remotecommand/websocket.go
#   Python: kubernetes.stream.WSClient

#' Open an interactive exec session on a pod
#'
#' Checks that the pod exists (one `GET` through the [ApiClient], so a missing
#' pod raises the API server's 404 and missing permissions its 403), then
#' opens a WebSocket to `/api/v1/namespaces/{ns}/pods/{name}/exec` and returns
#' a [PodExecSession] you can write to and read from.
#'
#' The `v5.channel.k8s.io` subprotocol (Kubernetes 1.29+) is offered first,
#' with `v4.channel.k8s.io` as a fallback; only v5 can signal end of input,
#' which `close_stdin()` needs.
#'
#' Requires the `nanonext` package (a Suggests dependency). The API server's
#' certificate is verified against the kubeconfig CA (or the system CA bundle)
#' and its hostname is checked, unless the kubeconfig sets
#' `insecure-skip-tls-verify`. See [pod_exec()] for which authentication
#' methods work.
#'
#' If the pod has several containers and `container` is `NULL`, the container
#' named by the `kubectl.kubernetes.io/default-container` annotation is used;
#' without one, an `rk8s_exec_error` lists the container names.
#'
#' @param client An [ApiClient] (typically `kube()$client`) or a `Kube`
#'   session from [kube()].
#' @param namespace Namespace of the pod.
#' @param name Pod name.
#' @param command Character vector: the command and its arguments, one
#'   element each (`c("ls", "-la")`, not `"ls -la"`). No shell is involved;
#'   use `c("sh", "-c", "...")` for shell syntax.
#' @param container Optional container name (see above for pods with more
#'   than one container).
#' @param stdin,stdout,stderr Logical; which streams to enable (default
#'   stdout+stderr only).
#' @param tty Logical; allocate a TTY (combines stdout+stderr; supports
#'   terminal resize events).
#' @return A [PodExecSession].
#' @examples
#' \dontrun{
#' k <- kube()
#' s <- pod_exec_open(k, "default", "nginx-abc", c("/bin/sh"), stdin = TRUE)
#' s$on_stdout(function(b) cat(rawToChar(b)))
#' s$write_stdin("ls -la\n")
#' s$wait(timeout = 2)   # dispatch the output before closing
#' s$close()
#' }
#' @export
pod_exec_open <- function(client, namespace, name, command,
                            container = NULL, stdin = FALSE, stdout = TRUE,
                            stderr = TRUE, tty = FALSE) {
  PodExecSession$new(client, namespace, name, command, container,
                      stdin, stdout, stderr, tty)
}

#' Run a command in a pod, capture stdout/stderr/exit code
#'
#' Higher-level one-shot wrapper over [pod_exec_open()] for the common case:
#' "run this and tell me what happened". Blocks until the remote command
#' exits and the connection closes. [kube_exec()] is the same call on a
#' `Kube` session, with the namespace defaulting to the session's.
#'
#' A command that runs and exits non-zero is not an error: its exit code is
#' returned. A command that cannot be started at all (for example, the
#' executable does not exist in the container) raises an `rk8s_exec_error`
#' carrying the kubelet's message (`$status` holds the `metav1.Status`).
#'
#' @section Authentication:
#' Exec and port-forward use a WebSocket client (`nanonext`) that sends a
#' bearer token, so not every kubeconfig user works:
#' * works: `token`, `tokenFile`, exec plugins (EKS, GKE, AKS, ...), OIDC
#'   `auth-provider`, in-cluster ServiceAccount tokens, and sessions made
#'   with [kube_token()];
#' * does not work: client certificates (the kind / minikube default; use
#'   [kube_token()]), basic auth (`username`/`password`), a cluster
#'   `proxy-url`, and `tls-server-name`. These raise an `rk8s_config_error`
#'   before any connection is made.
#'
#' @inheritParams pod_exec_open
#' @param stdin_data Optional character or raw vector to send on stdin
#'   before closing the input channel.
#' @param timeout Wall-clock cap in seconds (default 60). Sessions that
#'   exceed it are forcibly closed; `timed_out = TRUE` is set on the result.
#' @return A list with `stdout` (character), `stderr` (character),
#'   `exit_code` (integer, or `NA` if the session timed out or ended without
#'   a status), and `timed_out` (logical).
#' @examples
#' \dontrun{
#' k <- kube()
#' r <- pod_exec(k, "default", "nginx-abc", c("ls", "-la", "/"))
#' cat(r$stdout); message("exit ", r$exit_code)
#' }
#' @export
pod_exec <- function(client, namespace, name, command, container = NULL,
                      stdin_data = NULL, timeout = 60) {
  s <- PodExecSession$new(client, namespace, name, command, container,
                           stdin = !is.null(stdin_data),
                           stdout = TRUE, stderr = TRUE, tty = FALSE)
  out_buf <- list(); err_buf <- list()
  s$on_stdout(function(b) out_buf[[length(out_buf) + 1]] <<- b)
  s$on_stderr(function(b) err_buf[[length(err_buf) + 1]] <<- b)
  if (!is.null(stdin_data)) {
    s$write_stdin(stdin_data)
    s$close_stdin()
  }
  timed_out <- !s$wait(timeout)
  if (timed_out) s$close()
  collect <- function(buf) paste(vapply(buf, rawToChar, character(1)),
                                 collapse = "")
  res <- list(
    stdout = collect(out_buf),
    stderr = collect(err_buf),
    exit_code = s$exit_code,
    timed_out = timed_out
  )
  st <- s$error
  if (!is.null(st) && identical(st$status, "Failure") && is.na(s$exit_code)) {
    stream_abort("rk8s_exec_error",
      "exec of ", paste(command, collapse = " "), " in pod ", namespace, "/",
      name, " failed: ", st$message %||% st$reason %||% "unknown error",
      if (nzchar(res$stderr)) paste0("\nstderr: ", res$stderr),
      .fields = list(status = st, stdout = res$stdout, stderr = res$stderr))
  }
  res
}

#' Run a command in a pod (session verb)
#'
#' The `Kube`-session form of [pod_exec()]: `kube_exec(k, pod, command)`
#' runs `command` in `pod` in the session's default namespace. See
#' [pod_exec()] for the return value, errors and which authentication
#' methods work (client-certificate users: see [kube_token()]).
#'
#' @param k A `Kube` session from [kube()] or [kube_token()].
#' @param pod Pod name.
#' @param command Character vector: the command and its arguments.
#' @param namespace Namespace of the pod (default: the session's).
#' @param ... Passed to [pod_exec()]: `container`, `stdin_data`, `timeout`.
#' @inherit pod_exec return
#' @inheritSection pod_exec Authentication
#' @examples
#' \dontrun{
#' k <- kube()
#' r <- kube_exec(k, "nginx-abc", c("nginx", "-v"))
#' r$stderr
#' }
#' @export
kube_exec <- function(k, pod, command, namespace = k$namespace, ...) {
  if (!inherits(k, "Kube")) {
    stop("`k` must be a Kube session from kube().", call. = FALSE)
  }
  pod_exec(k, namespace, pod, command, ...)
}

# ---- shared by exec and port-forward ----------------------------------------

# Accept an ApiClient or a Kube session.
as_api_client <- function(x) {
  if (inherits(x, "Kube")) return(x$client)
  if (inherits(x, "ApiClient")) return(x)
  stop("`client` must be an ApiClient or a Kube session from kube(), not ",
       class(x)[1], ".", call. = FALSE)
}

check_pod_coords <- function(namespace, name) {
  ok <- function(x) is.character(x) && length(x) == 1L && !is.na(x) && nzchar(x)
  if (!ok(namespace)) {
    stop("`namespace` must be a single non-empty string.", call. = FALSE)
  }
  if (!ok(name)) stop("`name` must be a single non-empty string (the pod).",
                      call. = FALSE)
}

check_exec_command <- function(command) {
  if (missing(command) || is.null(command) || !is.character(command) ||
        length(command) == 0L || anyNA(command)) {
    stop("`command` must be a character vector such as c(\"ls\", \"-la\").",
         call. = FALSE)
  }
  if (length(command) == 1L && grepl(" ", command, fixed = TRUE)) {
    warning("`command` is a single string containing spaces, so it is run ",
            "as one executable named \"", command, "\". Pass a character ",
            "vector: c('", paste(strsplit(command, " +")[[1]],
                                  collapse = "', '"),
            "'), or c('sh', '-c', '", command, "') for shell syntax.",
            call. = FALSE)
  }
  invisible(command)
}

# GET the pod (one ordinary request, so a missing pod or missing permission
# raises the API server's own 404 / 403) and check that it can be exec'd
# into / forwarded to. Returns the container to use (or NULL).
check_pod_ready <- function(client, namespace, name, container = NULL,
                            what = "exec") {
  pod <- client$call_api(
    "/api/v1/namespaces/{namespace}/pods/{name}",
    path_params = list(namespace = namespace, name = name))
  phase <- pod$status$phase %||% "Unknown"
  if (phase %in% c("Succeeded", "Failed", "Pending")) {
    stream_abort("rk8s_exec_error",
      "pod ", namespace, "/", name, " is ", phase, "; ", what,
      " needs a running container.",
      .fields = list(phase = phase))
  }
  names <- vapply(pod$spec$containers %||% list(),
                  function(c) c$name %||% "", character(1))
  if (identical(what, "exec") && length(names)) {
    if (!is.null(container)) {
      if (!container %in% names) {
        stream_abort("rk8s_exec_error",
          "pod ", namespace, "/", name, " has no container \"", container,
          "\"; containers: ", paste(names, collapse = ", "), ".")
      }
    } else if (length(names) > 1L) {
      dflt <- pod$metadata$annotations[["kubectl.kubernetes.io/default-container"]]
      if (!is.null(dflt) && dflt %in% names) return(dflt)
      stream_abort("rk8s_exec_error",
        "pod ", namespace, "/", name, " has ", length(names),
        " containers; choose one with container = (",
        paste0("\"", names, "\"", collapse = ", "), ").")
    }
  }
  container
}

#' Pod exec session
#'
#' Returned by [pod_exec_open()]. Carries an open WebSocket; demuxes the
#' v5.channel.k8s.io (or v4 fallback) subprotocol; routes server-to-client
#' frames to user callbacks; sends client-to-server frames via `write_stdin()`/`resize()`.
#' Incoming frames are dispatched while `wait()` or `pump()` runs.
#'
#' @export
PodExecSession <- R6::R6Class(
  "PodExecSession",
  public = list(
    #' @field exit_code Exit code reported by the kubelet on `error` channel,
    #'   or `NA_integer_` if the session ended without one.
    exit_code = NA_integer_,
    #' @field error Last error condition (a `metav1.Status` parsed list), or
    #'   `NULL`.
    error = NULL,

    #' @description Construct. Usually you call [pod_exec_open()] instead.
    #' @param client An [ApiClient] or a `Kube` session.
    #' @param namespace,name,command,container,stdin,stdout,stderr,tty
    #'   See [pod_exec_open()].
    initialize = function(client, namespace, name, command, container,
                          stdin, stdout, stderr, tty) {
      client <- as_api_client(client)
      check_pod_coords(namespace, name)
      check_exec_command(command)
      private$client <- client
      private$callbacks <- list()
      private$closed <- FALSE
      private$ws <- private$open(namespace, name, command, container,
                                  stdin, stdout, stderr, tty)
    },

    #' @description Register a stdout callback; receives raw chunks.
    #' @param fn `function(raw)`: the byte payload (no channel prefix).
    on_stdout = function(fn) { private$callbacks$stdout <- fn; invisible(self) },

    #' @description Register a stderr callback.
    #' @param fn `function(raw)`.
    on_stderr = function(fn) { private$callbacks$stderr <- fn; invisible(self) },

    #' @description Register a callback fired when the kubelet's `error`
    #'   channel reports a `metav1.Status` (typically at session end with
    #'   the exit code; or earlier on container failure).
    #' @param fn `function(status_list)`.
    on_error = function(fn) { private$callbacks$error <- fn; invisible(self) },

    #' @description Register a close callback; fired once the WebSocket
    #'   transitions to closed.
    #' @param fn `function()`.
    on_close = function(fn) { private$callbacks$close <- fn; invisible(self) },

    #' @description Send bytes to the remote stdin.
    #' @param data Character or raw vector.
    write_stdin = function(data) {
      if (is.character(data)) data <- charToRaw(paste(data, collapse = ""))
      private$send(0L, data)
      invisible(self)
    },

    #' @description Resize the remote TTY. Only meaningful when `tty=TRUE`.
    #' @param width,height Integers (columns and rows).
    resize = function(width, height) {
      payload <- charToRaw(jsonlite::toJSON(
        list(Width = as.integer(width), Height = as.integer(height)),
        auto_unbox = TRUE))
      private$send(4L, payload)
      invisible(self)
    },

    #' @description Signal EOF on the remote stdin. Needs the
    #'   `v5.channel.k8s.io` subprotocol (Kubernetes 1.29+), which is offered
    #'   first; servers that only speak v4 have no way to close stdin and
    #'   ignore the message, so a command reading stdin to EOF keeps running
    #'   until the session is closed.
    close_stdin = function() {
      private$send(255L, as.raw(0L))   # v5 CLOSE for stream 0 (stdin)
      invisible(self)
    },

    #' @description Close the WebSocket.
    close = function() {
      private$finish()
      invisible(self)
    },

    #' @description Dispatch frames that arrive within `timeout` seconds to
    #'   the registered callbacks. Returns as soon as the first frame (and any
    #'   already queued behind it) has been handled, or after `timeout`.
    #' @param timeout Seconds to wait for a frame (default 0, i.e. ~1 ms).
    #' @return `TRUE` while the session is open, invisibly.
    pump = function(timeout = 0) {
      if (isTRUE(private$closed)) return(invisible(FALSE))
      frame <- private$ws$recv(timeout)
      while (!is.null(frame)) {
        private$handle_frame(frame)
        frame <- private$ws$recv(0)
      }
      # The status on the error channel is the last thing the API server
      # sends before closing. nanonext does not report a peer close to
      # recv(), so treat the status as end-of-session: drain anything still
      # in flight, then finish.
      if (!is.null(self$error)) {
        repeat {
          frame <- private$ws$recv(0.2)
          if (is.null(frame)) break
          private$handle_frame(frame)
        }
        private$finish()
      }
      if (private$ws$is_closed()) private$finish()
      invisible(!isTRUE(private$closed))
    },

    #' @description Block until the session closes or `timeout` elapses,
    #'   dispatching frames in the meantime.
    #' @param timeout Seconds (default 60).
    #' @return `TRUE` if the session ended naturally; `FALSE` on timeout.
    wait = function(timeout = 60) {
      deadline <- Sys.time() + timeout
      while (!isTRUE(private$closed)) {
        left <- as.numeric(difftime(deadline, Sys.time(), units = "secs"))
        if (left <= 0) break
        self$pump(min(0.1, left))
      }
      isTRUE(private$closed)
    }
  ),

  private = list(
    client = NULL,
    ws = NULL,
    callbacks = NULL,
    closed = FALSE,

    open = function(namespace, name, command, container, stdin, stdout,
                    stderr, tty) {
      cfg <- private$client$configuration
      path <- sprintf("/api/v1/namespaces/%s/pods/%s/exec",
                      path_segment(namespace, "namespace"), path_segment(name))
      protocol <- "v5.channel.k8s.io, v4.channel.k8s.io"
      # Configuration problems first (no network), then the pod, then dial.
      ws_plan(cfg, path, protocol = protocol)
      container <- check_pod_ready(private$client, namespace, name, container)
      enc <- function(x) utils::URLencode(x, reserved = TRUE)
      query <- c(
        sprintf("command=%s", vapply(command, enc, character(1))),
        if (!is.null(container)) sprintf("container=%s", enc(container)),
        sprintf("stdin=%s",  tolower(as.character(isTRUE(stdin)))),
        sprintf("stdout=%s", tolower(as.character(isTRUE(stdout)))),
        sprintf("stderr=%s", tolower(as.character(isTRUE(stderr)))),
        sprintf("tty=%s",    tolower(as.character(isTRUE(tty))))
      )
      ws_connect(cfg, path, query, protocol = protocol)
    },

    # Mark closed (once), close the transport, fire the close callback.
    finish = function() {
      if (isTRUE(private$closed)) return(invisible())
      private$closed <- TRUE
      try(private$ws$close(), silent = TRUE)
      cb <- private$callbacks$close; if (!is.null(cb)) cb()
      invisible()
    },

    send = function(channel, data) {
      stopifnot(is.raw(data))
      private$ws$send(c(as.raw(channel), data))
    },

    handle_frame = function(data) {
      if (!is.raw(data) || length(data) == 0) return()
      ch <- as.integer(data[1])
      payload <- if (length(data) > 1) data[-1] else raw(0)
      if (ch == 1L) {
        cb <- private$callbacks$stdout; if (!is.null(cb)) cb(payload)
      } else if (ch == 2L) {
        cb <- private$callbacks$stderr; if (!is.null(cb)) cb(payload)
      } else if (ch == 3L) {
        # error channel: the kubelet sends a metav1.Status JSON with the
        # exit code stuffed into status$details$causes[[*]]$message="123".
        st <- tryCatch(
          jsonlite::fromJSON(rawToChar(payload), simplifyVector = FALSE),
          error = function(e) NULL
        )
        if (!is.null(st)) {
          self$error <- st
          # Try to extract the exit code (kubelet convention).
          for (cause in st$details$causes %||% list()) {
            if (identical(cause$reason, "ExitCode")) {
              self$exit_code <- suppressWarnings(as.integer(cause$message))
              break
            }
          }
          # Status="Success" without an exit-code cause => exit 0.
          if (identical(st$status, "Success") && is.na(self$exit_code)) {
            self$exit_code <- 0L
          }
          cb <- private$callbacks$error; if (!is.null(cb)) cb(st)
        }
      }
      # ch 0 (stdin) and ch 4 (resize) are client->server; not expected here.
    }
  )
)
