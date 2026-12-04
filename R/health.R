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
      # Every interface: the kubelet probes the pod IP. Through the C
      # helper, because base R sockets can't poll on Windows (see
      # R/loopback.R).
      private$srv <- lb_listen(self$port, any = TRUE)$fd
      private$pending <- list()
    },

    # Answer every request whose head has arrived, without blocking.
    poll = function(ready = TRUE) {
      if (is.null(private$srv)) return(invisible(0L))
      repeat {
        fd <- tryCatch(lb_accept(private$srv, 0L), error = function(e) NA)
        if (is.na(fd)) break
        private$pending[[length(private$pending) + 1L]] <-
          list(fd = fd, buf = raw(0), since = as.numeric(Sys.time()))
      }
      n <- 0L
      keep <- list()
      for (p in private$pending) {
        chunk <- tryCatch(lb_recv(p$fd, 8192L), error = function(e) NULL)
        if (is.null(chunk)) { private$drop(p$fd); next }
        p$buf <- c(p$buf, chunk)
        head <- rawToChar(p$buf[p$buf != as.raw(0L)])
        if (grepl("\r?\n\r?\n", head)) {
          tryCatch(private$answer(p$fd, head, isTRUE(ready)),
                   error = function(e) NULL)
          private$drop(p$fd)
          n <- n + 1L
        } else if (as.numeric(Sys.time()) - p$since > self$request_timeout ||
                   length(p$buf) > 65536L) {
          private$drop(p$fd)
        } else {
          keep[[length(keep) + 1L]] <- p
        }
      }
      private$pending <- keep
      invisible(n)
    },

    close = function() {
      for (p in private$pending) private$drop(p$fd)
      private$pending <- list()
      if (!is.null(private$srv)) private$drop(private$srv)
      private$srv <- NULL
      invisible(self)
    }
  ),

  private = list(
    srv = NULL,
    pending = NULL,   # connections whose request head hasn't fully arrived

    drop = function(fd) try(lb_close(fd), silent = TRUE),

    # The response is a few hundred bytes; a fresh socket takes it at once,
    # but keep writing briefly in case it only takes part.
    send_all = function(fd, bytes) {
      deadline <- as.numeric(Sys.time()) + 1
      while (length(bytes) && as.numeric(Sys.time()) < deadline) {
        sent <- lb_send(fd, bytes)
        if (sent > 0) bytes <- bytes[-seq_len(sent)] else Sys.sleep(0.001)
      }
    },

    answer = function(fd, head, ready) {
      line <- strsplit(head, "\r?\n")[[1]][1]
      path <- sub("^[A-Z]+ ([^ ?]*).*$", "\\1", line)
      res <- switch(path,
        "/healthz" = list(200L, "OK", "ok"),
        "/readyz"  = if (ready) list(200L, "OK", "ok")
                     else list(503L, "Service Unavailable", "not ready"),
        list(404L, "Not Found", "not found"))
      body <- paste0(res[[3]], "\n")
      private$send_all(fd, charToRaw(paste0(
        "HTTP/1.1 ", res[[1]], " ", res[[2]], "\r\n",
        "Content-Type: text/plain\r\n",
        "Content-Length: ", nchar(body, type = "bytes"), "\r\n",
        "Connection: close\r\n\r\n", body)))
    }
  )
)
