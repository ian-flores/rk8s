# Run controllers: informers, a work queue and a reconcile function

Run controllers: informers, a work queue and a reconcile function

Run controllers: informers, a work queue and a reconcile function

## Details

A `Manager` runs one or more controllers in a single R process. Each
controller watches a primary resource (and optionally the resources it
creates), turns every change into a key on a
[WorkQueue](https://ian-flores.github.io/rk8s/reference/WorkQueue.md),
and calls your `reconcile` function with that key. This is the same
model as controller-runtime in Go and kopf in Python. The manager's loop
handles watch events and runs reconciles; with `workers > 1` the
reconciles run in background R processes while the loop carries on.

`reconcile(req)` or `reconcile(req, k)` receives `req`, a list with
`key`, `namespace` and `name`, and (if it takes a second argument) the
[Kube](https://ian-flores.github.io/rk8s/reference/Kube.md) session. It
should read the current state, make the cluster match what the object
asks for, and return:

- `NULL`: done until the next change.

- [`requeue()`](https://ian-flores.github.io/rk8s/reference/requeue.md):
  try again soon, with per-key exponential backoff.

- [`requeue_after()`](https://ian-flores.github.io/rk8s/reference/requeue.md)`(seconds)`:
  look again after a delay (e.g. to poll something outside the cluster).

Anything else is treated as `NULL`, with a warning (once per controller)
naming what was returned. Returning the function `requeue` itself,
rather than calling it, is treated as
[`requeue()`](https://ian-flores.github.io/rk8s/reference/requeue.md),
also with a warning. `controller()` checks that `reconcile` takes one
argument (`req`), two (`req, k`) or `...`.

An error is logged with
[`message()`](https://rdrr.io/r/base/message.html), including the
attempt number and the delay before the next try, and retried with
backoff; it does not stop the manager. Warnings raised by a reconcile
are re-signalled with a `"[<controller>] <key>: "` prefix.

By default reconciles run one at a time in the manager's process, so a
slow one delays the rest. With `workers = n`, up to `n` run at once in
background R processes. Each worker has its own
[Kube](https://ian-flores.github.io/rk8s/reference/Kube.md) session,
built from the manager's connection settings. The reconcile function is
sent to the workers together with the functions and values it refers to
from the global environment (helpers defined in your script), but
workers do not share variables with the manager: assigning with `<<-`
inside a reconcile changes the worker's copy only (`controller()` warns
when it sees `<<-` in a reconcile with `workers > 1`). Workers use the
manager's library paths
([`.libPaths()`](https://rdrr.io/r/base/libPaths.html)), and packages
attached in the manager's session (with
[`library()`](https://rdrr.io/r/base/library.html)) are attached in the
workers too. Workers need rk8s and `mirai` installed. Messages, warnings
and printed output from a reconcile in a worker are collected and
replayed by the manager when the reconcile finishes, prefixed with
`"[<controller>] <key>: "`. If the workers have not all started within
60 seconds, [`start()`](https://rdrr.io/r/stats/start.html) (and so
`run()`) fails with an error.

Changes to owned resources (`owns`) reconcile their owner: the object
named by an `ownerReferences` entry with `controller: true` whose kind
and API group match the primary resource.

## Public fields

- `kube`:

  The [Kube](https://ian-flores.github.io/rk8s/reference/Kube.md)
  session controllers use.

## Methods

### Public methods

- [`Manager$new()`](#method-Manager-new)

- [`Manager$controller()`](#method-Manager-controller)

- [`Manager$controllers()`](#method-Manager-controllers)

- [`Manager$start()`](#method-Manager-start)

- [`Manager$serve_health()`](#method-Manager-serve_health)

- [`Manager$step()`](#method-Manager-step)

- [`Manager$run()`](#method-Manager-run)

- [`Manager$stop()`](#method-Manager-stop)

- [`Manager$close()`](#method-Manager-close)

- [`Manager$print()`](#method-Manager-print)

- [`Manager$clone()`](#method-Manager-clone)

------------------------------------------------------------------------

### Method `new()`

Create a manager.

#### Usage

    Manager$new(k, poll_interval = 0.05)

#### Arguments

- `k`:

  A [Kube](https://ian-flores.github.io/rk8s/reference/Kube.md) session
  (from
  [`kube()`](https://ian-flores.github.io/rk8s/reference/Kube.md)).

- `poll_interval`:

  Seconds to sleep between passes when idle.

------------------------------------------------------------------------

### Method `controller()`

Add a controller.

#### Usage

    Manager$controller(
      ref,
      reconcile,
      owns = character(),
      namespace = NULL,
      label_selector = NULL,
      resync_seconds = NULL,
      name = NULL,
      base_delay = 0.25,
      max_delay = 300,
      workers = 1L
    )

#### Arguments

- `ref`:

  The primary resource, as for
  [`kube_get()`](https://ian-flores.github.io/rk8s/reference/kube_get.md)
  (e.g. `"pods"`, `"example.com/v1:Site"`).

- `reconcile`:

  `function(req)` or `function(req, k)`; see Details.

- `owns`:

  Resources this controller creates (refs). Changes to them reconcile
  their owner.

- `namespace`:

  Watch only this namespace. The default, `NULL`, watches all namespaces
  (for namespaced resources), not the session's namespace: operators
  usually work cluster-wide, and the RBAC that
  [`use_operator()`](https://ian-flores.github.io/rk8s/reference/use_operator.md)
  writes is a ClusterRole. Pass `k$namespace` to watch only the
  session's namespace.

- `label_selector`:

  Optional label selector for the primary resource: a string
  (`"app=web"`), a named character vector or a named list.

- `resync_seconds`:

  If set, requeue every primary object this often, even without changes.

- `name`:

  Controller name used in log messages (default: the kind).

- `base_delay, max_delay`:

  Retry backoff bounds, seconds (see
  [WorkQueue](https://ian-flores.github.io/rk8s/reference/WorkQueue.md)).

- `workers`:

  How many reconciles may run at once. With more than one, reconciles
  run in background R processes (via the `mirai` package) while the loop
  keeps handling events; one object is still never reconciled twice at
  the same time. See Details.

#### Returns

The controller, invisibly. It is an error to pass a `reconcile` that is
not `function(req)`, `function(req, k)` or a function taking `...`.

------------------------------------------------------------------------

### Method `controllers()`

The controllers added so far.

#### Usage

    Manager$controllers()

------------------------------------------------------------------------

### Method [`start()`](https://rdrr.io/r/stats/start.html)

List every watched resource and open the watches. `run()` does this for
you; call it yourself to drive
[`step()`](https://rdrr.io/r/stats/step.html)
([`step()`](https://rdrr.io/r/stats/step.html) calls it if you have
not). Every object already in the caches is queued for a reconcile, so a
manager can be started again after
[`close()`](https://rdrr.io/r/base/connections.html). With
`workers > 1`, it waits up to 60 seconds for the workers to start and
errors if they do not.

#### Usage

    Manager$start()

------------------------------------------------------------------------

### Method `serve_health()`

Answer Kubernetes probes on `port`: `GET /healthz` returns 200 whenever
the loop is turning, and `GET /readyz` returns 200 once the manager is
running or standing by for the leader lease (503 before). Requests are
answered by the manager's loop. With `workers = 1` that loop runs the
reconciles too, so a reconcile that hangs makes the liveness probe fail
and the pod is restarted; with `workers > 1` the loop keeps answering
while a worker hangs (that key just stays in flight). `run()` calls this
for you when given `health_port`.

#### Usage

    Manager$serve_health(port)

#### Arguments

- `port`:

  TCP port to listen on (all interfaces).

------------------------------------------------------------------------

### Method [`step()`](https://rdrr.io/r/stats/step.html)

One pass of the loop: handle watch events, then run the reconciles that
are ready. Waits up to `max_wait` seconds if there is nothing to do.
Calls [`start()`](https://rdrr.io/r/stats/start.html) first if the
manager is not started.

#### Usage

    Manager$step(max_wait = 0)

#### Arguments

- `max_wait`:

  Seconds to wait for work.

#### Returns

The number of reconciles run, invisibly.

------------------------------------------------------------------------

### Method `run()`

Run until `stop_seconds` pass or
[`stop()`](https://rdrr.io/r/base/stop.html) is called.

#### Usage

    Manager$run(
      stop_seconds = NULL,
      leader_election = NULL,
      lease_namespace = NULL,
      identity = NULL,
      health_port = NULL,
      ...
    )

#### Arguments

- `stop_seconds`:

  Optional time limit; `NULL` runs until
  [`stop()`](https://rdrr.io/r/base/stop.html).

- `leader_election`:

  Name of a Lease to hold while running. When set, the manager waits
  until it holds the lease, reconciles only while it does, and stops if
  the lease is lost. Use this whenever more than one replica runs.

- `lease_namespace`:

  Namespace of the Lease (default: the session's).

- `identity`:

  This replica's identity (default: host name and PID).

- `health_port`:

  If set, answer `/healthz` and `/readyz` on this port (see
  `serve_health()`), including while waiting for the lease.

- `...`:

  Passed to
  [`run_as_leader()`](https://ian-flores.github.io/rk8s/reference/run_as_leader.md)
  (lease timings).

------------------------------------------------------------------------

### Method [`stop()`](https://rdrr.io/r/base/stop.html)

Make `run()` return after the current reconcile.

#### Usage

    Manager$stop()

------------------------------------------------------------------------

### Method [`close()`](https://rdrr.io/r/base/connections.html)

Close every watch (and stop any workers). The caches are kept;
[`start()`](https://rdrr.io/r/stats/start.html) or `run()` can be called
again.

#### Usage

    Manager$close()

------------------------------------------------------------------------

### Method [`print()`](https://rdrr.io/r/base/print.html)

Print a summary of the manager and its controllers.

#### Usage

    Manager$print(...)

#### Arguments

- `...`:

  Unused.

------------------------------------------------------------------------

### Method `clone()`

The objects of this class are cloneable with this method.

#### Usage

    Manager$clone(deep = FALSE)

#### Arguments

- `deep`:

  Whether to make a deep clone.

## Examples

``` r
sample <- system.file("extdata", "kubeconfig.yaml", package = "rk8s")
k <- kube(config_file = sample)
mgr <- Manager$new(k)
mgr
#> <rk8s Manager> new, 0 controllers

if (FALSE) { # \dontrun{
# Adding a controller looks its resource up in the cluster:
mgr$controller(
  "example.com/v1:Site",
  owns = "apps/v1:Deployment",
  reconcile = function(req, k) {
    site <- tryCatch(
      kube_get(k, "example.com/v1:Site", req$name, namespace = req$namespace),
      rk8s_api_error = function(e) {
        if (e$exception$status == 404L) NULL else stop(e)   # only "not found"
      })
    if (is.null(site)) return(NULL)        # deleted; owned objects are GC'd
    # ... kube_apply() the Deployment it needs ...
    requeue_after(300)
  }
)
mgr$run(leader_election = "site-operator")
} # }
```
