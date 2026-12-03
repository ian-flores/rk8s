# A minimal HTTP responder for Kubernetes liveness and readiness probes,
# serviced from the Manager's loop (no threads, no extra packages).
#
#   GET /healthz -> 200 "ok" whenever the loop is turning. With workers = 1
#                   a hung reconcile stops the loop, nobody answers, the
#                   probe times out, and the kubelet restarts the pod. With
#                   workers > 1 the loop keeps answering while a worker hangs.
#   GET /readyz  -> 200 "ok" once the manager is running (or standing by
#                   for the leader lease), 503 "not ready" before that.
#   anything else -> 404.
#
# poll() never blocks: connections are accepted and read without blocking,
# kept between polls until their request head has arrived, and dropped if
# it hasn't within `request_timeout` seconds. A client that connects and
# sends nothing (a port scanner, a stuck probe) costs the loop nothing.
HealthServer <- R6::R6Class(
  "HealthServer",
  public = list(
    port = NULL,
    request_timeout = 2,

    initialize = function(port, request_timeout = 2) {
      self$port <- as.integer(port)
      self$request_timeout <- request_timeout
      private$srv <- serverSocket(self$port)
      private$pending <- list()
    },

    # Answer every request whose head has arrived, without blocking.
    poll = function(ready = TRUE) {
      if (is.null(private$srv)) return(invisible(0L))
      repeat {
        waiting <- tryCatch(socketSelect(list(private$srv), timeout = 0),
                            error = function(e) FALSE)
        if (!isTRUE(waiting[1])) break
        con <- tryCatch(
          socketAccept(private$srv, blocking = FALSE, open = "r+b"),
          error = function(e) NULL)
        if (is.null(con)) break
        private$pending[[length(private$pending) + 1L]] <-
          list(con = con, buf = raw(0), since = as.numeric(Sys.time()))
      }
      n <- 0L
      keep <- list()
      for (p in private$pending) {
        chunk <- tryCatch(readBin(p$con, raw(), 8192L), error = function(e) NULL)
        if (is.null(chunk)) { try(close(p$con), silent = TRUE); next }
        p$buf <- c(p$buf, chunk)
        head <- rawToChar(p$buf[p$buf != as.raw(0L)])
        if (grepl("\r?\n\r?\n", head)) {
          tryCatch(private$answer(p$con, head, isTRUE(ready)),
                   error = function(e) NULL)
          try(close(p$con), silent = TRUE)
          n <- n + 1L
        } else if (as.numeric(Sys.time()) - p$since > self$request_timeout ||
                   length(p$buf) > 65536L) {
          try(close(p$con), silent = TRUE)
        } else {
          keep[[length(keep) + 1L]] <- p
        }
      }
      private$pending <- keep
      invisible(n)
    },

    close = function() {
      for (p in private$pending) try(close(p$con), silent = TRUE)
      private$pending <- list()
      if (!is.null(private$srv)) try(close(private$srv), silent = TRUE)
      private$srv <- NULL
      invisible(self)
    }
  ),

  private = list(
    srv = NULL,
    pending = NULL,   # connections whose request head hasn't fully arrived

    answer = function(con, head, ready) {
      line <- strsplit(head, "\r?\n")[[1]][1]
      path <- sub("^[A-Z]+ ([^ ?]*).*$", "\\1", line)
      res <- switch(path,
        "/healthz" = list(200L, "OK", "ok"),
        "/readyz"  = if (ready) list(200L, "OK", "ok")
                     else list(503L, "Service Unavailable", "not ready"),
        list(404L, "Not Found", "not found"))
      body <- paste0(res[[3]], "\n")
      writeBin(charToRaw(paste0(
        "HTTP/1.1 ", res[[1]], " ", res[[2]], "\r\n",
        "Content-Type: text/plain\r\n",
        "Content-Length: ", nchar(body, type = "bytes"), "\r\n",
        "Connection: close\r\n\r\n", body)), con)
      flush(con)
    }
  )
)
