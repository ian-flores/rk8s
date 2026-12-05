#' Run controllers: informers, a work queue and a reconcile function
#'
#' A `Manager` runs one or more controllers in a single R process. Each
#' controller watches a primary resource (and optionally the resources it
#' creates), turns every change into a key on a [WorkQueue], and calls your
#' `reconcile` function with that key. This is the same model as
#' controller-runtime in Go and kopf in Python. The manager's loop handles
#' watch events and runs reconciles; with `workers > 1` the reconciles run
#' in background R processes while the loop carries on.
#'
#' `reconcile(req)` or `reconcile(req, k)` receives `req`, a list with
#' `key`, `namespace` and `name`, and (if it takes a second argument) the
#' [Kube] session. It should read the current state, make the cluster match
#' what the object asks for, and return:
#'
#' * `NULL`: done until the next change.
#' * [requeue()]: try again soon, with per-key exponential backoff.
#' * [requeue_after()]`(seconds)`: look again after a delay (e.g. to poll
#'   something outside the cluster).
#'
#' Anything else is treated as `NULL`, with a warning (once per controller)
#' naming what was returned. Returning the function `requeue` itself,
#' rather than calling it, is treated as `requeue()`, also with a warning.
#' `controller()` checks that `reconcile` takes one argument (`req`), two
#' (`req, k`) or `...`.
#'
#' An error is logged with [message()], including the attempt number and
#' the delay before the next try, and retried with backoff; it does not stop
#' the manager. Warnings raised by a reconcile are re-signalled with a
#' `"[<controller>] <key>: "` prefix.
#'
#' By default reconciles run one at a time in the manager's process, so a
#' slow one delays the rest. With `workers = n`, up to `n` run at once in
#' background R processes. Each worker has its own [Kube] session, built
#' from the manager's connection settings. The reconcile function is sent
#' to the workers together with the functions and values it refers to from
#' the global environment (helpers defined in your script), but workers do
#' not share variables with the manager: assigning with `<<-` inside a
#' reconcile changes the worker's copy only (`controller()` warns when it
#' sees `<<-` in a reconcile with `workers > 1`). Workers use the manager's
#' library paths ([.libPaths()]), and packages attached in the manager's
#' session (with `library()`) are attached in the workers too. Workers need
#' rk8s and `mirai` installed. Messages, warnings and printed output from a
#' reconcile in a worker are collected and replayed by the manager when the
#' reconcile finishes, prefixed with `"[<controller>] <key>: "`. If the
#' workers have not all started within 60 seconds, `start()` (and so
#' `run()`) fails with an error.
#'
#' Changes to owned resources (`owns`) reconcile their owner: the object
#' named by an `ownerReferences` entry with `controller: true` whose kind
#' and API group match the primary resource.
#'
#' @examples
#' sample <- system.file("extdata", "kubeconfig.yaml", package = "rk8s")
#' k <- kube(config_file = sample)
#' mgr <- Manager$new(k)
#' mgr
#'
#' \dontrun{
#' # Adding a controller looks its resource up in the cluster:
#' mgr$controller(
#'   "example.com/v1:Site",
#'   owns = "apps/v1:Deployment",
#'   reconcile = function(req, k) {
#'     site <- tryCatch(
#'       kube_get(k, "example.com/v1:Site", req$name, namespace = req$namespace),
#'       rk8s_api_error = function(e) {
#'         if (e$exception$status == 404L) NULL else stop(e)   # only "not found"
#'       })
#'     if (is.null(site)) return(NULL)        # deleted; owned objects are GC'd
#'     # ... kube_apply() the Deployment it needs ...
#'     requeue_after(300)
#'   }
#' )
#' mgr$run(leader_election = "site-operator")
#' }
#' @export
Manager <- R6::R6Class(
  "Manager",
  public = list(
    #' @field kube The [Kube] session controllers use.
    kube = NULL,

    #' @description Create a manager.
    #' @param k A [Kube] session (from [kube()]).
    #' @param poll_interval Seconds to sleep between passes when idle.
    initialize = function(k, poll_interval = 0.05) {
      if (!inherits(k, "Kube")) stop("`k` must be a Kube session from kube()", call. = FALSE)
      self$kube <- k
      private$poll_interval <- poll_interval
      private$ctls <- list()
      invisible(self)
    },

    #' @description Add a controller.
    #' @param ref The primary resource, as for [kube_get()] (e.g. `"pods"`,
    #'   `"example.com/v1:Site"`).
    #' @param reconcile `function(req)` or `function(req, k)`; see Details.
    #' @param owns Resources this controller creates (refs). Changes to them
    #'   reconcile their owner.
    #' @param namespace Watch only this namespace. The default, `NULL`,
    #'   watches all namespaces (for namespaced resources), not the session's
    #'   namespace: operators usually work cluster-wide, and the RBAC that
    #'   [use_operator()] writes is a ClusterRole. Pass `k$namespace` to
    #'   watch only the session's namespace.
    #' @param label_selector Optional label selector for the primary resource:
    #'   a string (`"app=web"`), a named character vector or a named list.
    #' @param resync_seconds If set, requeue every primary object this often,
    #'   even without changes.
    #' @param name Controller name used in log messages (default: the kind).
    #' @param base_delay,max_delay Retry backoff bounds, seconds (see
    #'   [WorkQueue]).
    #' @param workers How many reconciles may run at once. With more than
    #'   one, reconciles run in background R processes (via the `mirai`
    #'   package) while the loop keeps handling events; one object is still
    #'   never reconciled twice at the same time. See Details.
    #' @return The controller, invisibly. It is an error to pass a
    #'   `reconcile` that is not `function(req)`, `function(req, k)` or a
    #'   function taking `...`.
    controller = function(ref, reconcile, owns = character(), namespace = NULL,
                          label_selector = NULL, resync_seconds = NULL,
                          name = NULL, base_delay = 0.25, max_delay = 300,
                          workers = 1L) {
      ctl <- Controller$new(self$kube, ref, reconcile, owns = owns,
                            namespace = namespace,
                            label_selector = label_selector,
                            resync_seconds = resync_seconds, name = name,
                            base_delay = base_delay, max_delay = max_delay,
                            workers = workers)
      private$ctls[[length(private$ctls) + 1L]] <- ctl
      invisible(ctl)
    },

    #' @description The controllers added so far.
    controllers = function() private$ctls,

    #' @description List every watched resource and open the watches.
    #'   `run()` does this for you; call it yourself to drive `step()`
    #'   (`step()` calls it if you have not). Every object already in the
    #'   caches is queued for a reconcile, so a manager can be started again
    #'   after `close()`. With `workers > 1`, it waits up to 60 seconds for
    #'   the workers to start and errors if they do not.
    start = function() {
      for (ctl in private$ctls) ctl$start()
      private$started <- TRUE
      private$state <- "running"
      invisible(self)
    },

    #' @description Answer Kubernetes probes on `port`: `GET /healthz`
    #'   returns 200 whenever the loop is turning, and `GET /readyz` returns
    #'   200 once the manager is running or standing by for the leader lease
    #'   (503 before). Requests are answered by the manager's loop. With
    #'   `workers = 1` that loop runs the reconciles too, so a reconcile
    #'   that hangs makes the liveness probe fail and the pod is restarted;
    #'   with `workers > 1` the loop keeps answering while a worker hangs
    #'   (that key just stays in flight). `run()` calls this for you when
    #'   given `health_port`.
    #' @param port TCP port to listen on (all interfaces).
    serve_health = function(port) {
      if (!is.null(private$health)) private$health$close()
      private$health <- HealthServer$new(port)
      invisible(self)
    },

    #' @description One pass of the loop: handle watch events, then run the
    #'   reconciles that are ready. Waits up to `max_wait` seconds if there is
    #'   nothing to do. Calls `start()` first if the manager is not started.
    #' @param max_wait Seconds to wait for work.
    #' @return The number of reconciles run, invisibly.
    step = function(max_wait = 0) {
      if (!private$started) self$start()
      deadline <- as.numeric(Sys.time()) + max_wait
      n <- 0L
      repeat {
        private$poll_health()
        for (ctl in private$ctls) ctl$poll()
        for (ctl in private$ctls) {
          n <- n + ctl$process(check = private$check,
                              should_stop = function() private$stopping)
          if (private$stopping) break
        }
        if (n > 0 || private$stopping) break
        left <- deadline - as.numeric(Sys.time())
        if (left <= 0) break
        due <- min(vapply(private$ctls, function(c) c$queue$next_ready_in(), 0), Inf)
        Sys.sleep(max(0.001, min(left, private$poll_interval, due)))
      }
      invisible(n)
    },

    #' @description Run until `stop_seconds` pass or `stop()` is called.
    #' @param stop_seconds Optional time limit; `NULL` runs until `stop()`.
    #' @param leader_election Name of a Lease to hold while running. When
    #'   set, the manager waits until it holds the lease, reconciles only
    #'   while it does, and stops if the lease is lost. Use this whenever more
    #'   than one replica runs.
    #' @param lease_namespace Namespace of the Lease (default: the session's).
    #' @param identity This replica's identity (default: host name and PID).
    #' @param health_port If set, answer `/healthz` and `/readyz` on this port
    #'   (see `serve_health()`), including while waiting for the lease.
    #' @param ... Passed to [run_as_leader()] (lease timings).
    run = function(stop_seconds = NULL, leader_election = NULL,
                   lease_namespace = NULL, identity = NULL,
                   health_port = NULL, ...) {
      deadline <- if (is.null(stop_seconds)) Inf
                  else as.numeric(Sys.time()) + as.numeric(stop_seconds)
      private$stopping <- FALSE
      private$state <- "starting"
      if (!is.null(health_port)) {
        self$serve_health(health_port)
        on.exit({ private$health$close(); private$health <- NULL }, add = TRUE)
      }
      time_up <- function() {
        private$stopping || as.numeric(Sys.time()) >= deadline
      }
      loop <- function(leader = NULL) {
        private$check <- if (is.null(leader)) NULL else function() leader$check()
        on.exit({ private$check <- NULL; self$close() }, add = TRUE)
        self$start()
        repeat {
          if (time_up()) break
          if (!is.null(private$check)) private$check()
          self$step(min(0.25, deadline - as.numeric(Sys.time())))
        }
      }
      # While waiting for the lease: keep answering probes, and give up
      # waiting once time is up or stop() was called.
      standby <- function(seconds) {
        private$state <- "standby"
        until <- as.numeric(Sys.time()) + seconds
        repeat {
          if (time_up()) {
            stop(structure(class = c("rk8s_stop_waiting", "error", "condition"),
                           list(message = "stopped while waiting for the lease",
                                call = NULL)))
          }
          private$poll_health()
          left <- until - as.numeric(Sys.time())
          if (left <= 0) break
          Sys.sleep(min(0.1, left))
        }
      }
      if (is.null(leader_election)) {
        loop()
      } else {
        tryCatch(
          run_as_leader(
            self$kube$client,
            lease_name = leader_election,
            lease_namespace = lease_namespace %||% self$kube$namespace,
            identity = identity %||%
              paste0(Sys.info()[["nodename"]], "-", Sys.getpid()),
            on_started_leading = function(leader) loop(leader),
            on_wait = standby,
            ...
          ),
          rk8s_stop_waiting = function(e) NULL)
      }
      private$state <- "stopped"
      invisible(self)
    },

    #' @description Make `run()` return after the current reconcile.
    stop = function() {
      private$stopping <- TRUE
      invisible(self)
    },

    #' @description Close every watch (and stop any workers). The caches
    #'   are kept; `start()` or `run()` can be called again.
    close = function() {
      for (ctl in private$ctls) ctl$close()
      private$started <- FALSE
      invisible(self)
    },

    #' @description Print a summary of the manager and its controllers.
    #' @param ... Unused.
    print = function(...) {
      cat(sprintf("<rk8s Manager> %s, %d controller%s\n", private$state,
                  length(private$ctls), if (length(private$ctls) == 1L) "" else "s"))
      for (ctl in private$ctls) {
        cat(sprintf("  %s (%s:%s) queued: %d\n", ctl$name, ctl$api_version,
                    ctl$kind, ctl$queue$len()))
      }
      invisible(self)
    }
  ),

  private = list(
    ctls = NULL,
    poll_interval = 0.05,
    stopping = FALSE,
    started = FALSE,
    check = NULL,      # leader$check while running under leader election
    health = NULL,     # HealthServer, if serving probes
    state = "new",     # new, starting, standby, running, stopped

    poll_health = function() {
      if (!is.null(private$health)) {
        private$health$poll(ready = private$state %in% c("running", "standby"))
      }
    }
  )
)

#' Reconcile results
#'
#' Return one of these from a [Manager] reconcile function. Returning `NULL`
#' means the object is in the desired state.
#'
#' * `requeue()`: reconcile this object again soon, with per-key
#'   exponential backoff (for "not ready yet, try again").
#' * `requeue_after(seconds)`: reconcile it again after `seconds`, without
#'   backoff (for periodic checks).
#'
#' @param seconds Delay before the next reconcile: one non-negative number.
#' @param x A reconcile result (for `print()`).
#' @param ... Unused.
#' @return A reconcile result, an object of class `rk8s_requeue`.
#' @examples
#' requeue()
#' requeue_after(30)
#' @export
requeue <- function() structure(list(after = NULL), class = "rk8s_requeue")

#' @rdname requeue
#' @export
requeue_after <- function(seconds) {
  if (!is.numeric(seconds) || length(seconds) != 1L || is.na(seconds) ||
      seconds < 0) {
    stop("requeue_after(): `seconds` must be one non-negative number, not ",
         paste(deparse(seconds), collapse = " "), call. = FALSE)
  }
  structure(list(after = as.numeric(seconds)), class = "rk8s_requeue")
}

#' @rdname requeue
#' @export
print.rk8s_requeue <- function(x, ...) {
  if (is.null(x$after)) cat("<rk8s reconcile result> requeue with backoff\n")
  else cat(sprintf("<rk8s reconcile result> requeue after %gs\n", x$after))
  invisible(x)
}

# One primary resource, its owned resources, a work queue and a reconcile
# function. Created by Manager$controller().
Controller <- R6::R6Class(
  "Controller",
  public = list(
    name = NULL,
    queue = NULL,
    api_version = NULL,
    kind = NULL,

    initialize = function(k, ref, reconcile, owns = character(),
                          namespace = NULL, label_selector = NULL,
                          resync_seconds = NULL, name = NULL,
                          base_delay = 0.25, max_delay = 300, workers = 1L) {
      private$k <- k
      private$wants_kube <- check_reconcile(reconcile)
      private$reconcile <- reconcile
      private$workers <- max(1L, as.integer(workers))
      if (private$workers > 1L && !requireNamespace("mirai", quietly = TRUE)) {
        stop("workers > 1 needs the `mirai` package. Install with: ",
             "install.packages(\"mirai\")", call. = FALSE)
      }
      private$inflight <- list()
      info <- k$resource_and_name(ref)$resource$info
      self$api_version <- info$api_version
      self$kind <- info$kind
      self$name <- name %||% info$kind
      if (private$workers > 1L && uses_superassignment(reconcile)) {
        warning(sprintf(paste0(
          "[%s] reconcile uses `<<-`, but with workers > 1 it runs in other R ",
          "processes: the assignment changes the worker's copy, not the ",
          "manager's variable"), self$name), call. = FALSE)
      }
      self$queue <- WorkQueue$new(base_delay = base_delay, max_delay = max_delay)
      private$base_delay <- base_delay
      private$max_delay <- max_delay
      private$resync_seconds <- resync_seconds
      private$last_resync <- as.numeric(Sys.time())

      q <- drop_nulls(list(labelSelector = selector_string(label_selector)))
      private$primary <- Informer$new(k$client, collection_path(info, namespace),
                                      query_params = q)
      enqueue <- function(obj) {
        key <- object_key(obj)
        if (!is.na(key)) self$queue$add(key)
      }
      private$primary$add_event_handler(
        on_add = enqueue,
        on_update = function(old, new) enqueue(new),
        on_delete = enqueue)

      private$owned <- list()
      for (r in owns) {
        oinfo <- k$resource_and_name(r)$resource$info
        inf <- Informer$new(k$client, collection_path(oinfo, namespace))
        to_owner <- function(obj) {
          for (key in owner_keys(obj, self$api_version, self$kind,
                                 namespaced = isTRUE(info$namespaced))) {
            self$queue$add(key)
          }
        }
        inf$add_event_handler(
          on_add = to_owner,
          on_update = function(old, new) { to_owner(old); to_owner(new) },
          on_delete = to_owner)
        private$owned[[length(private$owned) + 1L]] <- inf
      }
    },

    start = function() {
      private$primary$start()
      for (inf in private$owned) inf$start()
      if (private$workers > 1L && is.null(private$profile)) private$start_pool()
      # On a first start the initial list has queued everything already (the
      # queue ignores duplicates). After close() and start() the informer
      # resumes from its cache without re-listing, so queue it all again.
      for (obj in private$primary$list()) {
        key <- object_key(obj)
        if (!is.na(key)) self$queue$add(key)
      }
      invisible(self)
    },

    # Handle watch events (and resync) without waiting.
    poll = function() {
      private$primary$poll(0)
      for (inf in private$owned) inf$poll(0)
      if (!is.null(private$resync_seconds) &&
          as.numeric(Sys.time()) - private$last_resync >= private$resync_seconds) {
        private$last_resync <- as.numeric(Sys.time())
        for (obj in private$primary$list()) {
          key <- object_key(obj)
          if (!is.na(key)) self$queue$add(key)
        }
      }
      invisible(self)
    },

    # Run reconciles for ready keys (at most `max_items`). `check` is called
    # before each one (leader election); `should_stop` says whether to stop
    # early.
    process = function(max_items = 50L, check = NULL,
                       should_stop = function() FALSE) {
      if (private$workers > 1L) {
        return(private$process_async(check, should_stop))
      }
      n <- 0L
      while (n < max_items && !should_stop()) {
        key <- self$queue$get()
        if (is.null(key)) break
        n <- n + 1L
        if (!is.null(check)) {
          tryCatch(check(), error = function(e) { self$queue$done(key); stop(e) })
        }
        private$reconcile_one(key)
        self$queue$done(key)
      }
      n
    },

    lister = function() private$primary$lister(),

    close = function() {
      private$primary$close()
      for (inf in private$owned) inf$close()
      private$stop_pool()
      invisible(self)
    },

    # Number of reconciles running in workers right now.
    busy = function() length(private$inflight)
  ),

  private = list(
    k = NULL,
    reconcile = NULL,
    wants_kube = FALSE,
    primary = NULL,
    owned = NULL,
    resync_seconds = NULL,
    last_resync = 0,

    workers = 1L,
    startup_timeout = 60L,
    warned_result = FALSE,
    base_delay = 0.25,
    max_delay = 300,
    profile = NULL,     # mirai compute profile while the pool is up
    setup = NULL,       # the everywhere() setup tasks, until stop_pool()
    inflight = NULL,    # key -> mirai

    request_for = function(key) {
      parts <- strsplit(key, "/", fixed = TRUE)[[1]]
      if (length(parts) == 2) {
        list(key = key, namespace = parts[1], name = parts[2])
      } else {
        list(key = key, namespace = NULL, name = parts[1])
      }
    },

    reconcile_one = function(key) {
      req <- private$request_for(key)
      prefix <- sprintf("[%s] %s: ", self$name, key)
      result <- tryCatch(
        withCallingHandlers(
          if (private$wants_kube) private$reconcile(req, private$k)
          else private$reconcile(req),
          warning = function(w) {
            # Re-signal with the controller and key instead of
            # "In private$reconcile(req)".
            warning(paste0(prefix, conditionMessage(w)), call. = FALSE)
            invokeRestart("muffleWarning")
          }),
        rk8s_leadership_lost = function(e) stop(e),
        error = function(e) reconcile_failure(conditionMessage(e)))
      private$apply_result(key, result)
    },

    # Decide what happens to `key` after a reconcile returned `result`.
    apply_result = function(key, result) {
      result <- private$check_result(result)
      if (inherits(result, "rk8s_reconcile_error")) {
        failures <- self$queue$num_requeues(key)
        delay <- min(private$base_delay * 2^failures, private$max_delay)
        self$queue$add_rate_limited(key)
        message(sprintf("[%s] reconcile %s failed (attempt %d, retrying in %s): %s",
                        self$name, key, failures + 1L, format_delay(delay),
                        result$message))
      } else if (inherits(result, "rk8s_requeue")) {
        if (is.null(result$after)) {
          self$queue$add_rate_limited(key)
        } else {
          self$queue$forget(key)
          self$queue$add_after(key, result$after)
        }
      } else {
        self$queue$forget(key)
      }
    },

    # Turn an unexpected reconcile result into NULL (or, for the function
    # `requeue` itself, into requeue()), warning once per controller.
    check_result = function(result) {
      if (is.null(result) || inherits(result, "rk8s_requeue") ||
          inherits(result, "rk8s_reconcile_error")) {
        return(result)
      }
      bare_requeue <- is_requeue_function(result)
      if (!private$warned_result) {
        private$warned_result <- TRUE
        what <- if (bare_requeue) "the function `requeue` (not `requeue()`)"
                else describe_value(result)
        warning(sprintf(paste0(
          "[%s] reconcile returned %s; expected NULL, requeue() or ",
          "requeue_after(seconds). Treating it as %s (warning once per ",
          "controller)"), self$name, what,
          if (bare_requeue) "requeue()" else "NULL"), call. = FALSE)
      }
      if (bare_requeue) requeue() else NULL
    },

    # Collect finished reconciles, then hand ready keys to idle workers.
    process_async = function(check, should_stop) {
      n <- 0L
      for (key in names(private$inflight)) {
        m <- private$inflight[[key]]
        if (mirai::unresolved(m)) next
        out <- m$data
        result <- if (mirai::is_error_value(out)) {
          reconcile_failure(if (mirai::is_mirai_error(out)) conditionMessage(out)
                            else paste("worker failed:", format(out)))
        } else if (inherits(out, "rk8s_worker_result")) {
          replay_worker_log(out$log, sprintf("[%s] %s: ", self$name, key))
          out$result
        } else out
        private$inflight[[key]] <- NULL
        private$apply_result(key, result)
        self$queue$done(key)
        n <- n + 1L
      }
      while (length(private$inflight) < private$workers && !should_stop()) {
        key <- self$queue$get()
        if (is.null(key)) break
        if (!is.null(check)) {
          tryCatch(check(), error = function(e) { self$queue$done(key); stop(e) })
        }
        private$inflight[[key]] <- mirai::mirai(
          utils::getFromNamespace("worker_run", "rk8s")(req),
          .args = list(req = private$request_for(key)),
          .compute = private$profile)
        n <- n + 1L
      }
      n
    },

    start_pool = function() {
      profile <- paste0("rk8s-", self$name, "-",
                        paste(sample(c(letters, 0:9), 8, TRUE), collapse = ""))
      mirai::daemons(private$workers, .compute = profile)
      private$profile <- profile
      # Set the library paths before anything loads rk8s, so a worker
      # finds the same packages (rk8s included) as the manager.
      setup <- mirai::everywhere(
        {
          .libPaths(lib_paths)
          utils::getFromNamespace("worker_setup", "rk8s")(
            cfg, namespace, field_manager, fn, wants_kube, pkgs)
        },
        .args = list(lib_paths = .libPaths(),
                     cfg = config_to_list(private$k$client$configuration),
                     namespace = private$k$namespace,
                     field_manager = private$k$field_manager,
                     # Serialized here, quietly: a reconcile whose
                     # enclosures include an attached package environment
                     # (as in testthat) makes serialize() warn that the
                     # package "may not be available when loading". The
                     # worker attaches the same packages before it
                     # unserializes the function.
                     fn = suppressWarnings(
                       serialize(bundle_function(private$reconcile), NULL)),
                     wants_kube = private$wants_kube,
                     pkgs = .packages()),
        .compute = profile)
      # Wait for every worker to be set up, so the first reconciles really
      # do run in parallel, and so a broken setup (rk8s not installed for
      # the workers, say) is reported here rather than on every reconcile.
      deadline <- as.numeric(Sys.time()) + private$startup_timeout
      results <- as.list(setup)
      private$setup <- results
      while (any(vapply(results, mirai::unresolved, logical(1)))) {
        if (as.numeric(Sys.time()) >= deadline) {
          private$stop_pool()
          stop(sprintf(paste0(
            "[%s] reconcile workers did not start within %ds; check that ",
            "rk8s and mirai are installed where the workers can load them"),
            self$name, private$startup_timeout), call. = FALSE)
        }
        Sys.sleep(0.05)
      }
      for (m in results) {
        if (mirai::is_error_value(m$data)) {
          msg <- if (mirai::is_mirai_error(m$data)) conditionMessage(m$data)
                 else format(m$data)
          private$stop_pool()
          stop(sprintf("[%s] could not start reconcile workers: %s", self$name, msg),
               call. = FALSE)
        }
      }
      invisible()
    },

    stop_pool = function() {
      if (is.null(private$profile)) return(invisible())
      for (key in names(private$inflight)) self$queue$done(key)
      private$inflight <- list()
      # mirai 2.7 / nanonext 1.10 can deadlock in daemons(0) (a hang in
      # nng_close) while workers are still running the everywhere() setup,
      # as after a startup timeout. Let the setup finish first, for a while;
      # workers that never connect do not trigger the hang.
      wait_until <- as.numeric(Sys.time()) + 30
      while (length(private$setup) &&
             any(vapply(private$setup, mirai::unresolved, logical(1))) &&
             as.numeric(Sys.time()) < wait_until) {
        Sys.sleep(0.02)
      }
      private$setup <- NULL
      try(mirai::daemons(0, .compute = private$profile), silent = TRUE)
      private$profile <- NULL
      invisible()
    }
  )
)

reconcile_failure <- function(msg) {
  structure(list(message = msg), class = "rk8s_reconcile_error")
}

# State of a worker process (set by worker_setup(), used by worker_run()).
worker_state <- new.env(parent = emptyenv())

# Runs in a worker process: attach the packages the manager's session has
# attached (a reconcile defined at the top of a script calls kube_get() and
# friends unqualified), build a session, and keep the function that
# reconciles one request. Errors are caught there so that they come back as
# ordinary results (a leadership condition cannot happen in a worker).
worker_setup <- function(cfg, namespace, field_manager, fn, wants_kube,
                         pkgs = character()) {
  for (p in rev(setdiff(pkgs, .packages()))) {
    suppressPackageStartupMessages(
      try(library(p, character.only = TRUE), silent = TRUE))
  }
  if (is.raw(fn)) fn <- unserialize(fn)
  k <- kube(client = ApiClient$new(config_from_list(cfg)),
            namespace = namespace, field_manager = field_manager)
  worker_state$run <- function(req) {
    captured(tryCatch(if (wants_kube) fn(req, k) else fn(req),
                      error = function(e) reconcile_failure(conditionMessage(e))))
  }
  invisible(TRUE)
}

# Evaluate `expr`, collecting the messages, warnings and printed output it
# produces (in order) instead of letting them go to the worker's console,
# which nobody sees. Returns an rk8s_worker_result for replay_worker_log().
captured <- function(expr) {
  log <- list()
  lines <- character()
  taken <- 0L
  tc <- textConnection("lines", "w", local = TRUE)
  sink(tc)
  sunk <- TRUE
  on.exit(if (sunk) { sink(); close(tc) }, add = TRUE)
  take_output <- function() {
    out <- textConnectionValue(tc)
    if (length(out) > taken) {
      log[[length(log) + 1L]] <<- list(type = "output",
                                       text = out[(taken + 1L):length(out)])
      taken <<- length(out)
    }
  }
  result <- withCallingHandlers(
    expr,
    message = function(m) {
      take_output()
      log[[length(log) + 1L]] <<- list(type = "message",
                                       text = sub("\n$", "", conditionMessage(m)))
      invokeRestart("muffleMessage")
    },
    warning = function(w) {
      take_output()
      log[[length(log) + 1L]] <<- list(type = "warning", text = conditionMessage(w))
      invokeRestart("muffleWarning")
    })
  sink()
  close(tc)          # flushes an incomplete last line into `lines`
  sunk <- FALSE
  if (length(lines) > taken) {
    log[[length(log) + 1L]] <- list(type = "output",
                                    text = lines[(taken + 1L):length(lines)])
  }
  structure(list(result = result, log = log), class = "rk8s_worker_result")
}

# Re-emit what captured() collected in a worker, in the manager.
replay_worker_log <- function(log, prefix) {
  for (e in log) {
    switch(e$type,
      message = message(prefix, e$text),
      warning = warning(paste0(prefix, e$text), call. = FALSE),
      output = cat(paste0(prefix, e$text, "\n"), sep = ""))
  }
  invisible()
}

# Check a reconcile function's arguments. Returns whether it takes the
# session as its second argument.
check_reconcile <- function(fn) {
  if (!is.function(fn)) {
    stop("`reconcile` must be a function(req) or function(req, k), not ",
         describe_value(fn), call. = FALSE)
  }
  f <- formals(fn)
  if ("..." %in% names(f)) return(TRUE)
  required <- vapply(f, function(x) identical(x, quote(expr = )), logical(1))
  if (length(f) < 1L || sum(required) > 2L) {
    stop(sprintf(paste0(
      "`reconcile` must be function(req) or function(req, k), but it takes ",
      "%s. It is called with the request (and the Kube session if it has a ",
      "second argument)."),
      if (length(f)) paste0("(", paste(names(f), collapse = ", "), ")")
      else "no arguments"), call. = FALSE)
  }
  length(f) >= 2L
}

# Is `x` the function requeue itself (returned instead of requeue())?
is_requeue_function <- function(x) {
  is.function(x) && identical(body(x), body(requeue)) &&
    identical(formals(x), formals(requeue))
}

# A short description of a value for messages.
describe_value <- function(x) {
  if (is.function(x)) return("a function")
  cls <- paste(class(x), collapse = "/")
  txt <- tryCatch(paste(utils::capture.output(utils::str(x, max.level = 1,
                                                          give.attr = FALSE)),
                        collapse = " "),
                  error = function(e) "")
  txt <- gsub("\\s+", " ", txt)
  if (nchar(txt) > 60) txt <- paste0(substr(txt, 1, 57), "...")
  sprintf("an object of class %s (%s)", cls, trimws(txt))
}

# Does a function (body) assign with `<<-`?
uses_superassignment <- function(fn) {
  "<<-" %in% all.names(body(fn))
}

format_delay <- function(seconds) {
  if (!is.finite(seconds)) return("never")
  if (seconds < 1) sprintf("%.2gs", seconds) else sprintf("%.3gs", seconds)
}

worker_run <- function(req) worker_state$run(req)

# Prepare a function to run in another R process. Functions and values it
# refers to that live in the global environment are not serialized with it
# (the global environment is sent by reference), so copy them, recursively
# for helper functions, into an environment placed in front of the
# function's own.
bundle_function <- function(fn) {
  bundle <- new.env(parent = environment(fn))
  seen <- character()
  todo <- list(fn)
  while (length(todo)) {
    f <- todo[[1]]
    todo <- todo[-1]
    for (name in setdiff(codetools::findGlobals(f), seen)) {
      seen <- c(seen, name)
      if (!exists(name, envir = globalenv(), inherits = FALSE)) next
      if (!identical(find_env(name, environment(fn)), globalenv())) next
      obj <- get(name, envir = globalenv())
      if (is.function(obj) && identical(environment(obj), globalenv())) {
        environment(obj) <- bundle
        todo[[length(todo) + 1L]] <- obj
      }
      assign(name, obj, envir = bundle)
    }
  }
  environment(fn) <- bundle
  fn
}

# The environment in which `name` is found, starting from `env`.
find_env <- function(name, env) {
  while (!identical(env, emptyenv())) {
    if (exists(name, envir = env, inherits = FALSE)) return(env)
    env <- parent.env(env)
  }
  NULL
}

# "namespace/name", or "name" for cluster-scoped objects.
object_key <- function(obj) {
  meta <- obj$metadata
  if (is.null(meta$name)) return(NA_character_)
  ns <- meta$namespace
  if (is.null(ns) || !nzchar(ns)) meta$name else paste0(ns, "/", meta$name)
}

# Keys of the owners of `obj` that are controllers of kind `kind` in the
# API group of `api_version` (any version). A cluster-scoped owner's key is
# its bare name, whatever the namespace of `obj`.
owner_keys <- function(obj, api_version, kind, namespaced = TRUE) {
  group <- function(av) if (grepl("/", av, fixed = TRUE)) sub("/.*$", "", av) else ""
  want <- group(api_version)
  ns <- obj$metadata$namespace
  keys <- character()
  for (r in obj$metadata$ownerReferences %||% list()) {
    if (!isTRUE(r$controller) || !identical(r$kind, kind)) next
    if (!identical(group(r$apiVersion %||% ""), want)) next
    keys <- c(keys, if (!namespaced || is.null(ns) || !nzchar(ns)) r$name
                    else paste0(ns, "/", r$name))
  }
  unique(keys)
}

# Collection path for a discovered resource; all namespaces when
# `namespace` is NULL.
collection_path <- function(info, namespace = NULL) {
  if (isTRUE(info$namespaced) && !is.null(namespace)) {
    sprintf("%s/namespaces/%s/%s", info$base_path,
            path_segment(namespace, "namespace"), info$name)
  } else {
    sprintf("%s/%s", info$base_path, info$name)
  }
}
