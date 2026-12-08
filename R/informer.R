#' Informer: a local cache of a resource, kept in sync by a watch
#'
#' An `Informer` performs an initial list of a resource, then watches for
#' subsequent changes and maintains a local cache keyed by
#' `namespace/name` (or just `name` for cluster-scoped resources). Event
#' handlers fire on add/update/delete.
#'
#' This is the R equivalent of client-go's `SharedIndexInformer`. Informers
#' are the canonical way to build controllers: one watch feeds many handlers
#' and many [Lister] views, without each consumer re-listing the API server.
#'
#' Lifecycle:
#' * `$run(stop_seconds = NULL)` - block, streaming events into the cache.
#'   Returns when `stop_seconds` of wall-clock time elapse (whether or not
#'   events arrive) or `$stop()` is called from a handler. Safe to re-invoke;
#'   the informer resumes from the last observed resourceVersion.
#' * `$start()`, then `$poll(max_wait)` in your own loop, then `$close()` -
#'   the same work without blocking, so one process can drive several
#'   informers (and other work) from a single loop. `poll()` handles events
#'   that have arrived, firing handlers, and returns.
#' * Transient failures (the API server unreachable or restarting: connection
#'   errors, HTTP 429 and 5xx) are retried with jittered backoff capped at
#'   30 seconds, by default forever (`max_retries`), as client-go does.
#'   Each watch connection asks the server to end it after a random 5 to 10
#'   minutes and has a client-side limit shortly after, so a connection that
#'   went silently dead is replaced.
#' * On 410 Gone (the watch fell too far behind), the informer re-lists and
#'   reconciles the cache against the fresh list: objects that disappeared
#'   fire `on_delete`, new ones `on_add`, and changed ones (different
#'   `resourceVersion`) `on_update`.
#' * Lists are fetched in pages of `page_size` items (`limit`/`continue`).
#' * `$has_synced()` - `TRUE` once the initial list has been absorbed.
#' * `$lister()` - return a [Lister] view over the current cache snapshot.
#'
#' An error in an event handler stops the informer and propagates out of
#' `$run()` / `$poll()` (the default, `on_error = "stop"`); with
#' `on_error = "warn"` it becomes a warning and the informer carries on.
#'
#' [kube_informer()] builds an informer from a resource reference such as
#' `"pods"` or `"example.com/v1:Site"` instead of a path.
#'
#' @examples
#' sample <- system.file("extdata", "kubeconfig.yaml", package = "rk8s")
#' k <- kube(config_file = sample)
#' inf <- Informer$new(
#'   k,
#'   resource_path = "/api/v1/namespaces/default/pods",
#'   object_from_list = V1Pod$from_list
#' )
#' inf$add_event_handler(
#'   on_add    = function(obj) message("add: ", obj$metadata$name),
#'   on_update = function(old, new) if (!identical(old$status, new$status))
#'                                    message("status change on ", new$metadata$name),
#'   on_delete = function(obj) message("gone: ", obj$metadata$name)
#' )
#'
#' \dontrun{
#' # Needs a cluster to watch:
#' inf$run(stop_seconds = 30)
#'
#' # Or drive it yourself, e.g. alongside other informers:
#' inf$start()
#' repeat inf$poll(1)
#'
#' pods <- inf$lister()
#' pods$get("nginx")
#' pods$list()
#' }
#' @export
Informer <- R6::R6Class(
  "Informer",
  public = list(
    #' @field client The backing [ApiClient] (a [Kube] session's `client`).
    client = NULL,
    #' @field resource_path Path template (no `{namespace}`/`{name}` unresolved).
    resource_path = NULL,
    #' @field object_from_list Optional constructor `function(list) -> R6`;
    #'   when supplied, cached objects are R6 instances. Otherwise raw lists.
    object_from_list = NULL,
    #' @field resource_version Last observed resourceVersion (used to resume).
    resource_version = NULL,

    #' @description Construct.
    #' @param client An [ApiClient], or a [Kube] session (its client is
    #'   used).
    #' @param resource_path Collection path, e.g.
    #'   "/api/v1/namespaces/default/pods" or "/api/v1/pods" for all-namespaces.
    #' @param query_params Extra query parameters (e.g. `list(labelSelector = ...)`).
    #' @param object_from_list Optional `from_list` constructor.
    #' @param page_size Items per list page (`limit`); `NULL` disables paging.
    #' @param on_error What to do when an event handler signals an error:
    #'   `"stop"` (default) propagates it; `"warn"` turns it into a warning
    #'   and carries on.
    #' @param max_retries How many consecutive transient failures of the
    #'   watch, or of a re-list after 410 Gone, to retry before raising the
    #'   error (`rk8s_connection_error` or the HTTP error). Default `Inf`.
    initialize = function(client, resource_path, query_params = list(),
                          object_from_list = NULL, page_size = 500L,
                          on_error = c("stop", "warn"), max_retries = Inf) {
      if (inherits(client, "Kube")) client <- client$client
      if (!inherits(client, "ApiClient")) {
        stop("`client` must be an ApiClient or a Kube session from kube()",
             call. = FALSE)
      }
      private$on_error <- match.arg(on_error)
      private$max_retries <- max_retries
      self$client <- client
      private$page_size <- page_size
      private$versions <- new.env(parent = emptyenv())
      self$resource_path <- resource_path
      self$object_from_list <- object_from_list
      private$query_params <- query_params
      private$store <- new.env(parent = emptyenv())
      private$handlers <- list()
      private$watch <- NULL
      private$synced <- FALSE
    },

    #' @description Register event handlers.
    #' @param on_add Function `function(obj)` called for each added object.
    #' @param on_update Function `function(old, new)`.
    #' @param on_delete Function `function(obj)`.
    #'   Each is checked up front to take the right number of arguments.
    add_event_handler = function(on_add = NULL, on_update = NULL, on_delete = NULL) {
      check_callback(on_add, 1L, "on_add", "function(obj)")
      check_callback(on_update, 2L, "on_update", "function(old, new)")
      check_callback(on_delete, 1L, "on_delete", "function(obj)")
      private$handlers[[length(private$handlers) + 1]] <- list(
        on_add = on_add, on_update = on_update, on_delete = on_delete
      )
      invisible(self)
    },

    #' @description List (unless the cache is already in sync) and open
    #'   the watch, without blocking. Follow with `$poll()`.
    start = function() {
      private$stopping <- FALSE
      if (!private$synced || is.null(self$resource_version)) private$relist()
      if (is.null(private$watch) || !private$watch$is_open()) {
        private$open_watch()
      }
      invisible(self)
    },

    #' @description Handle the events that have arrived, firing handlers.
    #'   Starts the informer if needed. After a 410 Gone it re-lists,
    #'   reconciles the cache and re-opens the watch.
    #' @param max_wait Seconds to wait when nothing is pending (default 0).
    #' @return The number of watch events handled, invisibly.
    poll = function(max_wait = 0) {
      if (!is.null(private$relist_at)) {
        # A re-list after 410 Gone failed; try again once its backoff is up.
        wait <- private$relist_at - as.numeric(Sys.time())
        if (wait > 0) {
          Sys.sleep(min(max_wait, wait))
          return(invisible(0L))
        }
        private$relist_at <- NULL
        if (!private$try_relist()) return(invisible(0L))
        private$open_watch()
      }
      if (is.null(private$watch) || !private$watch$is_open()) self$start()
      # Events left over from a batch whose handler failed come first.
      events <- c(private$pending,
                  private$watch$poll(if (length(private$pending)) 0 else max_wait))
      private$pending <- list()
      for (i in seq_along(events)) {
        e <- events[[i]]
        # If a handler errors, the rest of the batch is handled on the next
        # poll() instead of being lost (the watch has already moved past it).
        private$pending <- events[-seq_len(i)]
        private$handle_event(e$type, e$object)
        if (!is.null(e$resource_version)) {
          self$resource_version <- e$resource_version
        }
      }
      private$pending <- list()
      if (identical(private$watch$end_reason, "gone")) {
        # Our resourceVersion is too old; anything could have happened
        # while we were away. Re-list, reconcile, and watch again.
        self$resource_version <- NULL
        if (private$try_relist()) private$open_watch()
      }
      invisible(length(events))
    },

    #' @description Close the watch opened by `$start()` / `$poll()`. The
    #'   cache is kept; a later `$start()` resumes from the last
    #'   resourceVersion.
    close = function() {
      if (!is.null(private$watch)) private$watch$close()
      invisible(self)
    },

    #' @description Run the informer: list (or resume), notify handlers, then
    #'   watch until `stop_seconds` elapse or `$stop()` is called.
    #' @param stop_seconds Optional wall-clock limit. `NULL` runs until
    #'   `$stop()` is called from an event handler.
    run = function(stop_seconds = NULL) {
      deadline <- if (is.null(stop_seconds)) Inf
                  else as.numeric(Sys.time()) + as.numeric(stop_seconds)
      self$start()
      on.exit(self$close(), add = TRUE)
      repeat {
        if (private$stopping) break
        remaining <- deadline - as.numeric(Sys.time())
        if (remaining <= 0) break
        self$poll(min(0.2, remaining))
      }
      invisible(self)
    },

    #' @description Make a running `$run()` return. Call from an event
    #'   handler.
    stop = function() {
      private$stopping <- TRUE
      invisible(self)
    },

    #' @description Has the initial list completed?
    has_synced = function() isTRUE(private$synced),

    #' @description Return a [Lister] view over the current cache.
    lister = function() Lister$new(private$store),

    #' @description Return a list of all cached objects (snapshot).
    list = function() as.list(private$store)
  ),

  private = list(
    query_params = NULL,
    store = NULL,       # env: "namespace/name" -> object
    handlers = NULL,
    watch = NULL,
    synced = FALSE,

    key_for = function(obj) {
      meta <- if (is.null(obj$metadata)) list() else obj$metadata
      ns <- meta$namespace
      nm <- meta$name
      if (is.null(nm)) return(NA_character_)
      if (is.null(ns) || !nzchar(ns)) nm else paste0(ns, "/", nm)
    },

    wrap = function(raw) {
      if (is.null(self$object_from_list)) raw else self$object_from_list(raw)
    },

    page_size = NULL,
    versions = NULL,   # env: key -> resourceVersion of the cached object
    stopping = FALSE,
    pending = list(),  # watch events not yet handled (a handler failed)
    max_retries = Inf,
    relist_attempt = 0L,
    relist_at = NULL,  # when to retry a failed re-list (epoch seconds)

    # Re-list, treating an unreachable or overloaded server as transient:
    # schedule another try with backoff and return FALSE, or raise once
    # `max_retries` consecutive tries have failed.
    try_relist = function() {
      transient <- function(e) {
        private$relist_attempt <- private$relist_attempt + 1L
        if (private$relist_attempt > private$max_retries) stop(e)
        delay <- watch_backoff(private$relist_attempt)
        message(sprintf("informer on %s: re-list failed (%s); retrying in %.1fs (attempt %d)",
                        self$resource_path, conditionMessage(e), delay,
                        private$relist_attempt))
        private$relist_at <- as.numeric(Sys.time()) + delay
        FALSE
      }
      ok <- tryCatch({ private$relist(); TRUE },
                     rk8s_connection_error = transient,
                     rk8s_server_error = transient,
                     rk8s_too_many_requests = transient)
      if (ok) private$relist_attempt <- 0L
      ok
    },

    rv_of = function(raw) raw$metadata$resourceVersion %||% NA_character_,

    put = function(key, raw) {
      obj <- private$wrap(raw)
      assign(key, obj, envir = private$store)
      assign(key, private$rv_of(raw), envir = private$versions)
      obj
    },

    drop = function(key) {
      if (exists(key, envir = private$store, inherits = FALSE)) {
        rm(list = key, envir = private$store)
      }
      if (exists(key, envir = private$versions, inherits = FALSE)) {
        rm(list = key, envir = private$versions)
      }
    },

    on_error = "stop",

    fire = function(what, ...) {
      args <- list(...)
      for (h in private$handlers) {
        if (is.null(h[[what]])) next
        if (identical(private$on_error, "warn")) {
          tryCatch(do.call(h[[what]], args), error = function(e) {
            warning(sprintf("informer %s handler error: %s", what,
                            conditionMessage(e)), call. = FALSE)
          })
        } else {
          do.call(h[[what]], args)
        }
      }
    },

    list_all = function() {
      items <- list()
      cont <- NULL
      repeat {
        q <- private$query_params
        if (!is.null(private$page_size)) q$limit <- as.integer(private$page_size)
        if (!is.null(cont)) q[["continue"]] <- cont
        page <- self$client$call_api(
          resource_path = self$resource_path,
          method = "GET",
          query_params = q
        )
        items <- c(items, page$items %||% list())
        cont <- page$metadata[["continue"]]
        if (is.null(cont) || !nzchar(cont)) {
          self$resource_version <- page$metadata$resourceVersion
          break
        }
      }
      items
    },

    # List everything and reconcile the cache against it. On the first call
    # this just populates; afterwards it emits add/update/delete for the diff.
    relist = function() {
      items <- private$list_all()
      seen <- character()
      for (raw in items) {
        key <- private$key_for(raw)
        if (is.na(key)) next
        seen <- c(seen, key)
        if (exists(key, envir = private$store, inherits = FALSE)) {
          old <- get(key, envir = private$store, inherits = FALSE)
          old_rv <- get(key, envir = private$versions, inherits = FALSE)
          if (!identical(old_rv, private$rv_of(raw))) {
            # Store first: `fire()` passes `...` lazily, so a side effect in
            # its arguments would be skipped when no handler is registered.
            new_obj <- private$put(key, raw)
            private$fire("on_update", old, new_obj)
          }
        } else {
          new_obj <- private$put(key, raw)
          private$fire("on_add", new_obj)
        }
      }
      for (key in setdiff(ls(private$store, all.names = TRUE), seen)) {
        old <- get(key, envir = private$store, inherits = FALSE)
        private$drop(key)
        private$fire("on_delete", old)
      }
      private$synced <- TRUE
    },

    open_watch = function() {
      w <- Watch$new()
      w$open(self$client, self$resource_path,
             query_params = c(private$query_params,
                              list(allowWatchBookmarks = "true")),
             resource_version = self$resource_version,
             return_on_gone = TRUE,
             # Like client-go: the server ends each watch after 5-10
             # minutes (spread out so informers don't reconnect in step).
             server_timeout = stats::runif(1, 300, 600),
             max_retries = private$max_retries)
      private$watch <- w
    },

    handle_event = function(type, raw) {
      key <- private$key_for(raw)
      if (is.na(key)) return()
      known <- exists(key, envir = private$store, inherits = FALSE)
      old <- if (known) get(key, envir = private$store, inherits = FALSE) else NULL
      if (identical(type, "DELETED")) {
        private$drop(key)
        private$fire("on_delete", old %||% private$wrap(raw))
      } else if (identical(type, "ADDED") || identical(type, "MODIFIED")) {
        new_obj <- private$put(key, raw)
        if (known) private$fire("on_update", old, new_obj)
        else private$fire("on_add", new_obj)
      }
      # BOOKMARK events only carry resourceVersion; nothing else to do.
    }
  )
)
#' Create an informer for a resource
#'
#' Builds an [Informer] from a resource reference, resolved through
#' discovery the same way as [kube_get()], instead of a raw path.
#'
#' @param k A [Kube] session.
#' @param ref Resource reference, e.g. `"pods"`, `"apps/v1:Deployment"` or
#'   `"example.com/v1:Site"`.
#' @param namespace Namespace to watch. `NULL` (the default) watches all
#'   namespaces; it is ignored for cluster-scoped resources.
#' @param label_selector Optional label selector: a string (`"app=web"`), a
#'   named character vector or a named list (`list(app = "web")`).
#' @param ... Passed to `Informer$new()` (`object_from_list`, `page_size`,
#'   `on_error`).
#' @return An [Informer] (not started).
#' @examples
#' \dontrun{
#' k <- kube()
#' inf <- kube_informer(k, "pods", namespace = "default")
#' inf$add_event_handler(on_add = function(obj) message("add ", obj$metadata$name))
#' inf$run(stop_seconds = 10)
#' }
#' @export
kube_informer <- function(k, ref, namespace = NULL, label_selector = NULL, ...) {
  if (!inherits(k, "Kube")) {
    stop("`k` must be a Kube session from kube()", call. = FALSE)
  }
  info <- k$resource_and_name(ref)$resource$info
  Informer$new(k$client, collection_path(info, namespace),
               query_params = drop_nulls(list(
                 labelSelector = selector_string(label_selector))),
               ...)
}

#' Read-only indexed view over an Informer's cache
#'
#' A `Lister` is a cheap read-only wrapper over the cache an [Informer]
#' maintains. Use it in controllers to answer "does an object by this name
#' already exist?" without hitting the API server on every tick.
#'
#' Mirrors client-go's `Lister` / `NamespaceLister` interfaces.
#'
#' @export
Lister <- R6::R6Class(
  "Lister",
  public = list(
    #' @description Construct (usually via `Informer$lister()`).
    #' @param store An environment holding `namespace/name -> object`.
    initialize = function(store) {
      private$store <- store
    },

    #' @description All objects in the cache.
    list = function() unname(as.list(private$store)),

    #' @description Objects scoped to a namespace.
    #' @param namespace Namespace to filter on.
    namespace = function(namespace) {
      keys <- ls(envir = private$store)
      pref <- paste0(namespace, "/")
      unname(mget(keys[startsWith(keys, pref)], envir = private$store))
    },

    #' @description Fetch a single object by name.
    #' @param name Object name.
    #' @param namespace Optional namespace (for namespaced resources).
    get = function(name, namespace = NULL) {
      key <- if (is.null(namespace)) name else paste0(namespace, "/", name)
      if (!exists(key, envir = private$store, inherits = FALSE)) return(NULL)
      get(key, envir = private$store, inherits = FALSE)
    }
  ),

  private = list(store = NULL)
)
