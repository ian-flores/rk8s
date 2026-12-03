#' Watch a Kubernetes list endpoint
#'
#' Streams watch events (ADDED/MODIFIED/DELETED/BOOKMARK/ERROR) from any list
#' endpoint that supports `?watch=true`. Mirrors the Python client's
#' `kubernetes.watch.Watch` and client-go's `watch.Interface`.
#'
#' The server returns line-delimited JSON; each line is a `WatchEvent` with
#' `type` and `object` fields. The `object`'s `resourceVersion` is tracked so
#' the stream can be resumed after a 410 Gone.
#'
#' There are two ways to consume a watch:
#'
#' * `$stream()` blocks and calls a callback for each event.
#' * `$open()`, then `$poll()` repeatedly, then `$close()`. `poll()` returns
#'   the events that have arrived (waiting at most `max_wait` seconds), so a
#'   single R process can drive several watches from one loop. When the
#'   server ends a connection normally, `poll()` reconnects from the last
#'   resourceVersion, so callers see one continuous stream.
#'
#' @examples
#' \dontrun{
#' client <- new_client_from_config()
#' w <- Watch$new()
#' w$stream(
#'   client,
#'   resource_path = "/api/v1/namespaces/default/pods",
#'   callback = function(type, object) {
#'     cat(type, object$metadata$name, "\n")
#'     TRUE  # keep watching
#'   },
#'   timeout_seconds = 30
#' )
#'
#' # Polling
#' w <- Watch$new()
#' w$open(client, "/api/v1/namespaces/default/pods")
#' repeat {
#'   for (e in w$poll(1)) cat(e$type, e$object$metadata$name, "\n")
#' }
#' }
#' @export
Watch <- R6::R6Class(
  "Watch",
  public = list(
    #' @field resource_version Last observed resourceVersion. Used to resume.
    resource_version = NULL,
    #' @field stop_requested Set to TRUE by `$stop()` to break the loop.
    stop_requested = FALSE,
    #' @field end_reason Why the watch ended: `"stop"` (the callback returned
    #'   `FALSE`, or `$stop()` / `$close()` was called), `"timeout"`
    #'   (`timeout_seconds` elapsed), or `"gone"` (410 Gone with
    #'   `return_on_gone = TRUE`). `NULL` while the watch is open.
    end_reason = NULL,

    #' @description Stream events to a callback.
    #' @param client An [ApiClient].
    #' @param resource_path Path template for the list endpoint, with path
    #'   parameters already substituted (e.g. "/api/v1/namespaces/default/pods").
    #' @param query_params Additional query parameters (label selectors etc.).
    #'   `watch=true` is added automatically.
    #' @param callback Function `function(type, object)` invoked for each event.
    #'   Return `FALSE` to stop the stream. It is checked up front: it must
    #'   take two arguments (or `...`).
    #' @param timeout_seconds Total wall-clock budget for the whole call. The
    #'   stream reconnects after normal server hang-ups while time remains and
    #'   returns once it is spent, even if no events arrive. `NULL` (default)
    #'   watches until the callback returns `FALSE` or `$stop()` is called.
    #' @param resource_version Starting resourceVersion (defaults to last seen).
    #' @param return_on_gone If `TRUE`, return with `end_reason = "gone"` on
    #'   410 Gone so the caller can re-list (this is what [Informer] does). If
    #'   `FALSE` (default), restart the watch without a resourceVersion, which
    #'   replays the current state as `ADDED` events but cannot report objects
    #'   deleted while the watch was disconnected; a message says so when it
    #'   happens.
    #' @param on_error What to do when `callback` signals an error:
    #'   `"stop"` (the default) closes the watch and re-raises the error;
    #'   `"warn"` turns it into a warning and keeps watching.
    stream = function(client, resource_path, query_params = list(), callback,
                      timeout_seconds = NULL, resource_version = NULL,
                      return_on_gone = FALSE, on_error = c("stop", "warn")) {
      on_error <- match.arg(on_error)
      check_callback(callback, 2L, "callback", "function(type, object)")
      self$open(client, resource_path, query_params = query_params,
                resource_version = resource_version,
                timeout_seconds = timeout_seconds,
                return_on_gone = return_on_gone)
      on.exit(if (self$is_open()) private$finish("stop"), add = TRUE)
      while (self$is_open()) {
        # The resourceVersion before this batch: poll() has already moved
        # past every event in it.
        delivered_rv <- self$resource_version
        for (e in self$poll(0.2)) {
          keep <- if (identical(on_error, "stop")) {
            # On error, resume from the last event delivered, so the
            # failed event and the rest of the batch are not skipped.
            withCallingHandlers(callback(e$type, e$object), error = function(err) {
              self$resource_version <- delivered_rv
            })
          } else {
            tryCatch(callback(e$type, e$object), error = function(err) {
              warning("watch callback error: ", conditionMessage(err),
                      call. = FALSE)
              TRUE
            })
          }
          delivered_rv <- e$resource_version %||% delivered_rv
          if (isFALSE(keep) || self$stop_requested) {
            # Resume from the last event actually delivered, not from the
            # end of the batch.
            if (!is.null(e$resource_version)) {
              self$resource_version <- e$resource_version
            }
            self$stop_requested <- TRUE
            break
          }
        }
        if (self$stop_requested) private$finish("stop")
      }
      invisible(self)
    },

    #' @description Open the watch for polling with `$poll()`.
    #' @param client,resource_path,query_params,resource_version,return_on_gone
    #'   As for `$stream()`.
    #' @param timeout_seconds Optional overall limit; once it passes, `poll()`
    #'   closes the watch with `end_reason = "timeout"`.
    #' @param server_timeout Optional `timeoutSeconds` for each connection.
    #'   The server ends the connection after this long and `poll()`
    #'   reconnects; a client-side limit a few seconds later catches a
    #'   connection that went silently dead. `NULL` leaves it to the server
    #'   (usually 30-60 minutes).
    #' @param max_retries How many consecutive transient failures
    #'   (connection errors, and HTTP 429, 500, 502, 503 or 504 when
    #'   (re)connecting) to retry, with jittered exponential backoff capped at
    #'   30 seconds, before raising the error (`rk8s_connection_error`, or
    #'   the HTTP error such as `rk8s_server_error`). Any event resets the
    #'   count. Other HTTP errors (401, 403, 404, ...) are raised at once.
    open = function(client, resource_path, query_params = list(),
                    resource_version = NULL, timeout_seconds = NULL,
                    server_timeout = NULL, return_on_gone = FALSE,
                    max_retries = 10L) {
      if (self$is_open()) private$finish("stop")
      self$stop_requested <- FALSE
      self$end_reason <- NULL
      private$client <- client
      private$path <- resource_path
      private$query <- query_params
      private$return_on_gone <- isTRUE(return_on_gone)
      private$server_timeout <- server_timeout
      private$max_retries <- max_retries
      private$attempt <- 0L
      private$retry_at <- NULL
      private$deadline <- if (is.null(timeout_seconds)) Inf
                          else as.numeric(Sys.time()) + as.numeric(timeout_seconds)
      self$resource_version <- resource_version %||% self$resource_version
      private$open_flag <- TRUE
      private$connect()
      invisible(self)
    },

    #' @description Return the events that have arrived, waiting up to
    #'   `max_wait` seconds for the first one.
    #' @param max_wait Seconds to wait when nothing is pending (default 0:
    #'   just collect what is already there).
    #' @return A list of events, each `list(type, object, resource_version)`.
    #'   Empty when nothing arrived or the watch is closed.
    poll = function(max_wait = 0) {
      events <- list()
      if (!self$is_open()) return(events)
      started <- as.numeric(Sys.time())
      repeat {
        if (self$stop_requested) { private$finish("stop"); break }
        now <- as.numeric(Sys.time())
        if (now >= private$deadline) { private$finish("timeout"); break }
        left <- max(0, max_wait - (now - started))
        if (!is.null(private$retry_at)) {
          # Waiting to reconnect after a transient failure.
          if (now >= private$retry_at) {
            private$retry_at <- NULL
            private$connect()
            if (!self$is_open()) break
            next
          }
          wait <- min(left, private$retry_at - now, private$deadline - now)
          if (wait <= 0) break
          Sys.sleep(min(wait, 0.05))
          next
        }
        # Let curl move data for up to 50 ms; the data callback appends
        # whatever arrives to private$incoming.
        curl::multi_run(timeout = min(0.05, left, private$deadline - now),
                        pool = private$pool)
        events <- c(events, private$drain())
        if (!self$is_open()) break            # gone with return_on_gone
        if (!is.null(private$failure)) {
          msg <- private$failure
          if (as.numeric(Sys.time()) >= private$deadline) {
            private$finish("timeout"); break
          }
          if (private$lived_full_term(msg)) {
            # The client-side backstop ended a connection that ran its
            # whole server_timeout: the same as a normal end.
            private$disconnect()
            private$connect()
            if (!self$is_open()) break
            next
          }
          private$retry_later(sprintf("connection failed (%s)", msg), function() {
            connection_stop(private$client$configuration$host,
                            paste("watch connection failed:", msg),
                            timed_out = is_timeout(NULL, msg))
          })
          next
        }
        if (isTRUE(private$done)) {
          code <- private$status()
          if (code == 410) { private$gone(); if (!self$is_open()) break; next }
          if (code >= 400) {
            resp <- httr2::response(
              status_code = code, url = private$url, method = "GET",
              headers = list(`Content-Type` = "application/json"),
              body = private$error_body)
            if (code %in% c(429L, 500L, 502L, 503L, 504L)) {
              private$retry_later(sprintf("HTTP %d", code),
                                  function() api_stop(resp))
              next
            }
            private$finish("stop")
            api_stop(resp)
          }
          # The server ended this connection normally; carry on from the
          # last resourceVersion. One that ended at once without sending
          # anything is retried after a pause rather than in a tight loop.
          private$attempt <- 0L
          quick <- !private$conn_data &&
            as.numeric(Sys.time()) - private$conn_started < 0.5
          private$disconnect()
          if (as.numeric(Sys.time()) >= private$deadline) {
            private$finish("timeout"); break
          }
          if (quick) {
            private$retry_at <- as.numeric(Sys.time()) + 1
            next
          }
          private$connect()
          if (!self$is_open()) break
          next
        }
        if (length(events) > 0) break
        if (as.numeric(Sys.time()) - started >= max_wait) break
      }
      events
    },

    #' @description Is the watch open (for polling)?
    is_open = function() isTRUE(private$open_flag),

    #' @description Close a watch opened with `$open()`.
    close = function() {
      if (self$is_open()) private$finish("stop")
      invisible(self)
    },

    #' @description Ask the watch to end: `$stream()` returns after the
    #'   current event, and the next `$poll()` closes the watch.
    stop = function() {
      self$stop_requested <- TRUE
      invisible(self)
    }
  ),

  private = list(
    client = NULL,
    path = NULL,
    query = NULL,
    return_on_gone = FALSE,
    server_timeout = NULL,
    max_retries = 10L,
    attempt = 0L,       # consecutive transient failures so far
    retry_at = NULL,    # when to reconnect after one (epoch seconds)
    conn_started = 0,
    conn_data = FALSE,  # has the current connection delivered anything?
    conn_limit = NULL,  # client-side limit of the current connection, s
    deadline = Inf,
    buf = "",
    open_flag = FALSE,
    # curl multi transfer state for the current connection
    pool = NULL,
    handle = NULL,
    url = NULL,
    incoming = NULL,
    error_body = raw(0),
    done = FALSE,
    failure = NULL,

    # Open one watch connection. The transfer runs on a curl multi pool, so
    # nothing here blocks: the API server may hold the first body bytes of a
    # resumed watch until there is an event (up to a minute for a bookmark),
    # and a curl *connection* would wait for them in open().
    connect = function() {
      remaining <- private$deadline - as.numeric(Sys.time())
      if (remaining <= 0) return(private$finish("timeout"))
      q <- c(private$query, list(watch = "true"))
      if (!is.null(self$resource_version)) {
        q$resourceVersion <- self$resource_version
      }
      per_conn <- c(if (is.finite(remaining)) remaining,
                    if (!is.null(private$server_timeout)) private$server_timeout)
      if (length(per_conn)) {
        q$timeoutSeconds <- max(1L, as.integer(ceiling(min(per_conn))))
      }
      private$conn_limit <- if (length(per_conn)) min(per_conn) + 5 else NULL
      req <- private$client$call_api(
        resource_path = private$path,
        method = "GET",
        query_params = q,
        accept = "application/json",
        stream = TRUE
      )
      h <- curl::new_handle()
      if (length(req$options)) curl::handle_setopt(h, .list = req$options)
      curl::handle_setheaders(h, .list = lapply(
        httr2::req_get_headers(req, redacted = "reveal"), as.character))
      curl::handle_setopt(h, url = req$url)
      if (!is.null(private$conn_limit)) {
        # Backstop in case the server ignores timeoutSeconds, or the
        # connection died without either side noticing.
        curl::handle_setopt(h, timeout_ms = as.integer(private$conn_limit * 1000))
      }
      # Notice a peer that vanished (NAT or load balancer dropped the flow)
      # on a long, quiet watch.
      curl::handle_setopt(h, tcp_keepalive = 1L, tcp_keepidle = 30L,
                          tcp_keepintvl = 15L)
      private$conn_started <- as.numeric(Sys.time())
      private$conn_data <- FALSE
      private$pool <- curl::new_pool()
      private$handle <- h
      private$url <- req$url
      private$incoming <- list()
      private$error_body <- raw(0)
      private$done <- FALSE
      private$failure <- NULL
      private$buf <- ""
      curl::multi_add(
        h,
        data = function(x, ...) {
          private$incoming[[length(private$incoming) + 1L]] <- x
        },
        done = function(res) private$done <- TRUE,
        fail = function(msg) private$failure <- msg,
        pool = private$pool
      )
      # Start the transfer (DNS, TLS, request) without waiting for a reply.
      curl::multi_run(timeout = 0, pool = private$pool)
    },

    status = function() {
      if (is.null(private$handle)) return(0L)
      as.integer(curl::handle_data(private$handle)$status_code)
    },

    # Hand data that has arrived to the line parser. Error responses are
    # kept whole for the error message instead.
    drain = function() {
      if (!length(private$incoming)) return(list())
      chunk <- do.call(c, private$incoming)
      private$incoming <- list()
      # curl ends every transfer, failed ones too, with an empty chunk.
      if (!length(chunk)) return(list())
      if (private$status() >= 400) {
        private$error_body <- c(private$error_body, chunk)
        return(list())
      }
      # Data on a healthy connection: the server is back.
      private$attempt <- 0L
      private$conn_data <- TRUE
      private$parse(chunk)
    },

    disconnect = function() {
      if (!is.null(private$handle)) {
        try(curl::multi_cancel(private$handle), silent = TRUE)
      }
      private$handle <- NULL
      private$pool <- NULL
      private$incoming <- list()
    },

    # A transient failure: reconnect after a jittered, capped backoff, or
    # call `raise` once `max_retries` consecutive failures have happened.
    retry_later = function(reason, raise) {
      private$disconnect()
      private$attempt <- private$attempt + 1L
      if (private$attempt > private$max_retries) {
        private$finish("stop")
        raise()
      }
      delay <- watch_backoff(private$attempt)
      message(sprintf("watch on %s: %s; reconnecting in %.1fs (attempt %d)",
                      private$path, reason, delay, private$attempt))
      private$retry_at <- as.numeric(Sys.time()) + delay
      invisible()
    },

    # Did the current connection fail by running into its client-side
    # limit, i.e. after living its full term?
    lived_full_term = function(msg) {
      !is.null(private$conn_limit) && is_timeout(NULL, msg) &&
        as.numeric(Sys.time()) - private$conn_started >= private$conn_limit - 0.5
    },

    finish = function(reason) {
      private$retry_at <- NULL
      private$disconnect()
      private$open_flag <- FALSE
      self$end_reason <- reason
      invisible()
    },

    # 410 Gone: our resourceVersion is too old.
    gone = function() {
      private$disconnect()
      if (private$return_on_gone) return(private$finish("gone"))
      # Restart from "now"; the server replays current state as ADDED.
      message(sprintf(paste0(
        "watch on %s: resourceVersion %s is too old (410 Gone); restarting ",
        "from the current state. Objects are re-sent as ADDED, and objects ",
        "deleted in the meantime are not reported (use an Informer, or ",
        "return_on_gone = TRUE and re-list, to see them)"),
        private$path, self$resource_version %||% "?"))
      self$resource_version <- NULL
      private$connect()
    },

    # Split a chunk into complete lines and turn them into events.
    parse = function(chunk) {
      buf <- paste0(private$buf, rawToChar(chunk))
      # `strsplit("a\n", "\n")` drops the trailing empty piece, so decide
      # whether the last piece is complete from the trailing newline.
      pieces <- strsplit(buf, "\n", fixed = TRUE)[[1]]
      if (endsWith(buf, "\n")) {
        lines <- pieces
        private$buf <- ""
      } else {
        lines <- if (length(pieces) > 1) pieces[-length(pieces)] else character()
        private$buf <- if (length(pieces)) pieces[length(pieces)] else ""
      }
      out <- list()
      for (line in lines) {
        if (!nzchar(line)) next
        evt <- tryCatch(jsonlite::fromJSON(line, simplifyVector = FALSE),
                        error = function(e) NULL)
        if (is.null(evt)) next
        obj <- evt$object
        if (identical(evt$type, "ERROR")) {
          if (isTRUE(as.integer(obj$code %||% NA) == 410L) ||
              identical(obj$reason, "Gone") || identical(obj$reason, "Expired")) {
            private$gone()
            # After a restart (return_on_gone = FALSE) the rest of this
            # chunk belongs to the old stream; drop it.
            break
          }
          message(sprintf("watch ERROR: %s", obj$message %||% "unknown"))
          next
        }
        rv <- obj$metadata$resourceVersion
        if (!is.null(rv)) self$resource_version <- rv
        out[[length(out) + 1L]] <- list(type = evt$type, object = obj,
                                        resource_version = rv)
      }
      out
    }
  )
)

# Delay before reconnecting a watch after `attempt` consecutive transient
# failures: 0.5s doubling, capped at 30s, with jitter.
watch_backoff <- function(attempt) {
  min(30, 0.5 * 2^(attempt - 1)) * stats::runif(1, 0.5, 1)
}

# Check a user callback up front: a function that can be called with
# `nargs` positional arguments.
check_callback <- function(fn, nargs, what, shape) {
  if (is.null(fn)) return(invisible())
  ok <- is.function(fn) && {
    f <- formals(fn)
    if (is.primitive(fn)) TRUE
    else if ("..." %in% names(f)) TRUE
    else {
      required <- sum(vapply(f, function(x) identical(x, quote(expr = )), logical(1)))
      length(f) >= nargs && required <= nargs
    }
  }
  if (!ok) {
    got <- if (!is.function(fn)) paste("a", class(fn)[1])
           else paste0("function(", paste(names(formals(fn)), collapse = ", "), ")")
    stop(sprintf("`%s` must be %s, not %s", what, shape, got), call. = FALSE)
  }
  invisible()
}
