# Changelog

## rk8s (development version)

### Breaking changes

- [`kube_scale()`](https://ian-flores.github.io/rk8s/reference/kube_scale.md)
  now takes `(k, ref, replicas, name = NULL)`, so
  `kube_scale(k, "deployment/web", 3)` works. The old order,
  `kube_scale(k, "deployment", "web", replicas = 3)`, is an error; write
  `kube_scale(k, "deployment/web", 3)` or
  `kube_scale(k, "deployment", replicas = 3, name = "web")`. A resource
  without a `scale` subresource gets a clear error.
- `namespace = NULL` in
  [`kube_get()`](https://ian-flores.github.io/rk8s/reference/kube_get.md)
  and
  [`kube_list()`](https://ian-flores.github.io/rk8s/reference/kube_list.md)
  (and `DynamicResource$list()`) now lists across all namespaces, as it
  already did for
  [`kube_watch()`](https://ian-flores.github.io/rk8s/reference/kube_watch.md)
  and `Manager`. It previously meant `"default"`. Single-object calls
  with `namespace = NULL` use the session namespace, and raise
  `rk8s_namespace_required` when there is none.
- An error in a
  [`kube_watch()`](https://ian-flores.github.io/rk8s/reference/kube_watch.md)
  `on_event` callback now ends the watch and is raised again, instead of
  becoming a warning per event. Pass `on_error = "warn"` for the old
  behaviour. `Informer` event handlers work the same way
  (`Informer$new(on_error =)`), and handlers are checked for the right
  number of arguments when added.
- [`pod_exec()`](https://ian-flores.github.io/rk8s/reference/pod_exec.md)
  raises `rk8s_exec_error` when the command cannot be started (for
  example, the executable does not exist), instead of returning empty
  output with `exit_code = NA`. A command that runs and exits non-zero
  still returns its exit code. Exec and port-forward fetch the pod
  first, so a missing pod raises `rk8s_not_found` instead of a
  connection error.
- Exec and port-forward refuse, with an `rk8s_config_error`, a cluster
  `proxy-url` (previously ignored without warning) and basic-auth users,
  in addition to client-certificate users and `tls-server-name`.
- Ordinary requests now time out after 30 seconds, with 5 seconds to
  connect (`Configuration$timeout`, new
  `Configuration$connect_timeout`). There was no limit before. Use
  `kube(timeout = Inf)` to remove it. Watches, followed logs, exec and
  port-forward are not affected.
- POST requests and non-apply PATCH requests are no longer retried on
  429, since a retry could apply them twice. PUT, DELETE and server-side
  apply are retried on 429 and dropped connections; GET and HEAD also on
  500, 502, 503 and 504.
- [`kube_apply()`](https://ian-flores.github.io/rk8s/reference/kube_apply.md)
  and
  [`kube_create()`](https://ian-flores.github.io/rk8s/reference/kube_create.md)
  return the object itself for a single-document manifest, and a list
  only for several documents.
  [`kube_apply()`](https://ian-flores.github.io/rk8s/reference/kube_apply.md),
  [`kube_create()`](https://ian-flores.github.io/rk8s/reference/kube_create.md),
  [`kube_patch()`](https://ian-flores.github.io/rk8s/reference/kube_patch.md),
  [`kube_delete()`](https://ian-flores.github.io/rk8s/reference/kube_delete.md)
  and
  [`kube_scale()`](https://ian-flores.github.io/rk8s/reference/kube_scale.md)
  return an `rk8s_object` invisibly;
  [`kube_delete()`](https://ian-flores.github.io/rk8s/reference/kube_delete.md)
  and
  [`kube_scale()`](https://ian-flores.github.io/rk8s/reference/kube_scale.md)
  used to return visibly.
- [`list_kube_config_contexts()`](https://ian-flores.github.io/rk8s/reference/list_kube_config_contexts.md)
  returns a data frame (`name`, `cluster`, `user`, `namespace`,
  `current`) instead of a nested list.
- ConfigMap and Secret `data` and `stringData` values are converted to
  strings before sending (`TRUE` becomes `"true"`), and an `NA` value is
  an error naming the key. Previously such manifests failed with a 500.
- `Manager$controller()` errors when `reconcile` doesn’t take `req`,
  `req, k` or `...`. A reconcile that returns something other than
  `NULL`,
  [`requeue()`](https://ian-flores.github.io/rk8s/reference/requeue.md)
  or
  [`requeue_after()`](https://ian-flores.github.io/rk8s/reference/requeue.md)
  gets a warning (once per controller) and is treated as `NULL`;
  returning `requeue` uncalled counts as
  [`requeue()`](https://ian-flores.github.io/rk8s/reference/requeue.md).
- [`set_owner()`](https://ian-flores.github.io/rk8s/reference/set_owner.md)
  errors when the object is in a different namespace from its owner, or
  is cluster-scoped with a namespaced owner. Kubernetes would have
  garbage-collected such an object.

### Kubernetes versions

- Generated models write back the fields they don’t know exactly as
  read, including explicit `null`s.
- rk8s supports the Kubernetes releases upstream still maintains (1.35,
  1.36 and 1.37 today), and the integration tests run on each.
- The generated classes now come from Kubernetes 1.37 (were 1.31). This
  adds the classes of APIs added since, such as `resource.k8s.io/v1`
  (`ResourceV1Api`), and removes 117 classes of nine alpha and beta API
  versions that Kubernetes itself has dropped, such as
  `flowcontrol.apiserver.k8s.io/v1beta3` and
  `networking.k8s.io/v1beta1`. No stable class was removed or renamed.
- Generated classes are built from compact tables when first used,
  instead of being stored as ~900 R6 classes, which cuts the installed
  size from about 25 MB to 3.4 MB. Model help pages now list each field
  and its type, API help pages list each method with its usage, and
  [`?rk8s_models`](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
  and
  [`?rk8s_api_classes`](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
  describe how they work.
- Generated models send arrays and maps of plain values as JSON arrays
  and objects. Previously a one-element array such as
  `command = "sleep"` was sent as a string, which the API server
  rejects, and a named vector such as `labels = c(app = "web")` lost its
  names.
- Generated model classes keep fields they don’t know: `$from_list()`
  stores them and `$to_list()` writes them back. Previously, reading an
  object from a cluster newer than the classes and writing it back
  dropped every field added since, which `replace` calls then removed on
  the server.
- Generated models with nothing set now serialize as
  [`{}`](https://rdrr.io/r/base/Paren.html) instead of `[]`, so objects
  with empty fields such as `securityContext: {}` (common in pods read
  from the API) can be written back.
- New `kube_version(k)` reports the cluster’s Kubernetes version and the
  release the generated classes come from.
- Generated class names are locked once released
  (`tools/gen/names.tsv`), so a new API group with a same-named type no
  longer renames an existing class.
- The help pages of generated classes and methods added after Kubernetes
  1.27 say which release added them, so you can tell what an older
  cluster serves.

### Windows

- On Windows, R’s curl uses Schannel, which ignores the cluster CA from
  the kubeconfig and trusts only the Windows certificate store, so
  clusters with their own CA (kind, minikube, most self-managed
  clusters) were refused with “issued by an authority that is not
  trusted”. rk8s cannot switch curl’s TLS backend once curl is loaded,
  so the connection error now explains the two fixes: set
  `CURL_SSL_BACKEND=openssl` in `.Renviron`, or import the CA into the
  Windows store. CI now runs on Windows with both backends.
- On Windows with Schannel, a kubeconfig user with a client certificate
  now gets an `rk8s_config_error` explaining that Schannel cannot use it
  and how to switch curl to OpenSSL, instead of curl’s “Problem with the
  local SSL certificate”.
- On Schannel, rk8s asks curl to check certificate revocation on a
  best-effort basis: cluster certificates carry no CRL or OCSP
  endpoints, and kubectl does no revocation checks at all.

### Errors

- Errors are classed conditions that inherit from `rk8s_error`. HTTP
  errors have a class per status: `rk8s_unauthorized` (401),
  `rk8s_forbidden` (403), `rk8s_not_found` (404), `rk8s_conflict` (409),
  `rk8s_gone` (410), `rk8s_invalid` (422), `rk8s_too_many_requests`
  429. and `rk8s_server_error` (5xx), plus `rk8s_http_<code>` and
       `rk8s_api_error` as before. The condition carries `status`,
       `reason`, `body`, `path` and `method`; `exception` is kept.
- New classes for other failures: `rk8s_connection_error` (unreachable
  server, TLS failure, timeout; fields `host`, `curl_message`),
  `rk8s_config_error` (missing or malformed kubeconfig, unknown context,
  with the available contexts listed), `rk8s_exec_error` (exec
  credential plugins and pod exec), `rk8s_unknown_resource` (with
  `suggestions`) and `rk8s_namespace_required`. See
  [`?"rk8s-conditions"`](https://ian-flores.github.io/rk8s/reference/rk8s-conditions.md).
- A 404 from a discovery endpoint says the group/version isn’t served
  and suggests the CRD may not be installed or `Established`.
- `kube_get(missing_ok = TRUE)` returns `NULL` for an object that
  doesn’t exist.
- `options(rk8s.verbose = TRUE)` logs each retry.
  [`kube()`](https://ian-flores.github.io/rk8s/reference/Kube.md) gains
  `timeout` and `max_retries`.

### Verbs

- An object read with
  [`kube_get()`](https://ian-flores.github.io/rk8s/reference/kube_get.md)
  can be changed and passed to
  [`kube_apply()`](https://ian-flores.github.io/rk8s/reference/kube_apply.md)
  or
  [`kube_create()`](https://ian-flores.github.io/rk8s/reference/kube_create.md):
  its `metadata$managedFields`, which server-side apply refuses, are
  dropped (and for
  [`kube_create()`](https://ian-flores.github.io/rk8s/reference/kube_create.md)
  also its `resourceVersion` and `uid`).
  [`kube_apply()`](https://ian-flores.github.io/rk8s/reference/kube_apply.md)
  keeps the `resourceVersion`, so it fails with a conflict if the object
  changed since it was read.
- In ConfigMap and Secret YAML, `data` and `stringData` values that look
  like numbers keep their text: `version: 1.10` is sent as `"1.10"` and
  `mode: 0755` as `"0755"`. They were read as numbers and sent as
  `"1.1"` and `"493"`.
- A `DELETE` whose connection dropped after the request was sent and
  whose retry then gets 404 is reported as done (a `Status` of
  `"Success"`), since the first attempt deleted the object, instead of
  raising `rk8s_not_found`.
- Resource references keep colons in object names, so
  `kube_get(k, "clusterrole/system:node")` works. Only a prefix that
  looks like a group/version (`"apps/v1:Deployment"`) is read as one.
- New
  [`kube_create()`](https://ian-flores.github.io/rk8s/reference/kube_create.md)
  (POST; fails if the object exists) and
  [`kube_patch()`](https://ian-flores.github.io/rk8s/reference/kube_patch.md)
  with `type = "merge"` (default), `"strategic"` or `"json"`.
- New
  [`kube_resources()`](https://ian-flores.github.io/rk8s/reference/kube_resources.md):
  what the cluster serves, as a data frame, like
  `kubectl api-resources`.
- Resource references are resolved the way kubectl does them: plural,
  singular, short name, kind, or `plural.group`, for built-in and custom
  resources alike, through API discovery when the name isn’t in the
  built-in table. Discovery is re-run once on a miss, so a CRD installed
  mid-session is found. `"apiVersion:Kind/name"` works. An unknown name
  raises `rk8s_unknown_resource` with close matches.
- [`kube_logs()`](https://ian-flores.github.io/rk8s/reference/kube_logs.md)
  takes `"pod/name"` and workload references such as `"deployment/web"`
  (it picks a ready pod and says which), and gains `on_line` for
  `follow = TRUE`.
- [`kube_watch()`](https://ian-flores.github.io/rk8s/reference/kube_watch.md)
  gains `on_error`, and its `on_event` is checked up front.
- Label and field selectors can be a named list or named character
  vector (`list(app = "web")`).
- List items carry `kind` and `apiVersion`, so they can be passed to
  [`kube_patch_status()`](https://ian-flores.github.io/rk8s/reference/kube_patch_status.md)
  and
  [`set_owner()`](https://ian-flores.github.io/rk8s/reference/set_owner.md).
  [`as.data.frame()`](https://rdrr.io/r/base/as.data.frame.html) on a
  list shows `Pod` instead of `PodList` as the kind.
- Printing an `rk8s_object` hides `metadata$managedFields`. Printing a
  `Kube` session shows its context, server, namespace and user; printing
  a `Manager` or a requeue result is a short summary.
- In manifests read from YAML, sequences always stay arrays, so
  `command: ["sh"]` no longer reaches the server as a string. In R
  manifests, write one-element arrays with
  [`list()`](https://rdrr.io/r/base/list.html) or
  [`I()`](https://rdrr.io/r/base/AsIs.html).
- [`kube_apply()`](https://ian-flores.github.io/rk8s/reference/kube_apply.md)
  mentions `force = TRUE` when it fails with a field manager conflict.

### Exec and port-forward

- Port-forward serves its local connections at the same time, each over
  its own WebSocket, so a browser’s parallel requests and clients that
  reconnect at once work. Before, connections were served one at a time.
  A connection stays open until the local client closes it (or the pod
  side fails), however long it is idle; it was closed after 1.5 seconds
  without traffic, which cut database sessions and slow responses.
- [`kube_token()`](https://ian-flores.github.io/rk8s/reference/kube_token.md)
  sessions keep the original `connect_timeout`.
- Exec credential plugins follow `interactiveMode`: a plugin is told it
  is interactive (and gets R’s stdin) when R runs interactively on a
  terminal, unless it says `Never`; `Always` without a terminal is a
  clear error. With processx installed, a plugin’s stderr (sign-in
  prompts, device codes) is shown while it runs instead of only after a
  failure.
- An OIDC token refresh is limited by `Configuration$timeout`, and an
  unreachable issuer raises `rk8s_connection_error` instead of waiting
  indefinitely.
- New `kube_exec(k, pod, command)` and
  `kube_port_forward(k, pod, ports)`, session forms of
  [`pod_exec()`](https://ian-flores.github.io/rk8s/reference/pod_exec.md)
  and
  [`pod_port_forward()`](https://ian-flores.github.io/rk8s/reference/pod_port_forward.md)
  with the namespace defaulting to the session’s.
  [`kube_port_forward()`](https://ian-flores.github.io/rk8s/reference/kube_port_forward.md)
  takes `80` or `"8080:80"`.
  [`pod_exec()`](https://ian-flores.github.io/rk8s/reference/pod_exec.md),
  [`pod_exec_open()`](https://ian-flores.github.io/rk8s/reference/pod_exec_open.md),
  [`pod_port_forward()`](https://ian-flores.github.io/rk8s/reference/pod_port_forward.md)
  and
  [`pod_port_forward_open()`](https://ian-flores.github.io/rk8s/reference/pod_port_forward_open.md)
  also accept a `Kube` session as `client`.
- New `kube_token(k, service_account)`: a session that authenticates
  with a ServiceAccount token from the TokenRequest API, for exec and
  port-forward from client-certificate kubeconfigs such as kind’s.
- In a pod with several containers and no `container`, exec uses the
  `kubectl.kubernetes.io/default-container` annotation, or errors
  listing the container names.
- [`pod_port_forward()`](https://ian-flores.github.io/rk8s/reference/pod_port_forward.md)
  opens a separate WebSocket for each local connection, so one failed
  upstream connection is logged and the bridge keeps accepting. The
  bridge gains `$log()`; its startup errors include the child’s log. The
  child process is stopped when the bridge is garbage collected. Before
  starting, the pod is fetched and, where allowed, a
  SelfSubjectAccessReview checks `pods/portforward`. Tokens from exec
  plugins, token files and OIDC are re-read for each new connection.
- `PodPortForwardSession` gains `on_error()`.

### Controllers

- The lease renewer bounds each renewal by the retry period and does its
  own retrying, so a renewal request that hangs no longer outlasts the
  renew deadline and gives up leadership although the server was only
  briefly slow.
- The health server no longer blocks the manager loop on a client that
  connects and sends nothing (it used to stall for about 4 seconds per
  such connection): requests are read without blocking, and a request
  whose head has not arrived within 2 seconds is dropped. It now uses
  the package’s own socket code, because base R’s
  [`socketSelect()`](https://rdrr.io/r/base/socketSelect.html) waits at
  least 0.2 seconds on Windows even with `timeout = 0`, which slowed
  every turn of the loop there.
- Watches, informers and `Manager` survive an API server that restarts
  or is briefly unreachable: connection errors, and HTTP 429 and 5xx
  when a watch (re)connects, are retried with jittered backoff capped at
  30 seconds. Before, one such failure ended
  [`kube_watch()`](https://ian-flores.github.io/rk8s/reference/kube_watch.md),
  `Informer$run()` and `Manager$run()` with an error. `Watch$open()`
  gains `max_retries` (default 10); `Informer$new()` gains `max_retries`
  (default `Inf`, as in client-go), which also covers re-listing after
  410 Gone. Once retries run out, a failed watch connection raises
  `rk8s_connection_error` instead of a plain error.
- Informer watches ask the server to end each connection after a random
  5 to 10 minutes and give up a few seconds after that on their own, and
  watches enable TCP keepalive, so a connection that died silently (a
  dropped NAT or load balancer flow) is replaced instead of leaving the
  cache stale with no error.
- An error in an `Informer` handler no longer loses the rest of the
  events that arrived with the failing one: they are handled on the next
  `poll()`. `Watch$stream()` likewise resumes from the last event its
  callback finished, not from the end of the batch.
- [`kube_informer()`](https://ian-flores.github.io/rk8s/reference/kube_informer.md)
  and `Manager$controller()` accept a named list or named character
  vector as `label_selector`, like the verbs. A named vector was sent as
  a malformed selector, and a list was an error.
- Controllers for a cluster-scoped kind queue the right key for changes
  to the namespaced objects they own (`"name"`, not `"namespace/name"`),
  so the same object is not queued twice or reconciled twice at once.
- [`run_as_leader()`](https://ian-flores.github.io/rk8s/reference/run_as_leader.md)
  (and `Manager$run(leader_election =)`) times lease expiry from when it
  saw the lease record change, with its own clock, as client-go does.
  Comparing the holder’s `renewTime` with the local clock let a machine
  whose clock ran ahead take a lease that was still being renewed.
- Stopping a worker pool no longer hangs when it happens while the
  workers are still starting (for example after a startup timeout).
  mirai’s `daemons(0)` can deadlock in that window, so the manager now
  lets the worker setup finish (for up to 30 seconds) before shutting
  the pool down.
- New `kube_informer(k, ref, namespace)` builds an `Informer` from a
  resource reference. `Informer$new()` and
  [`run_as_leader()`](https://ian-flores.github.io/rk8s/reference/run_as_leader.md)
  accept a `Kube` session.
- `Manager`: messages, warnings and printed output from reconciles in
  workers are captured and replayed with a `[controller] key:` prefix;
  workers get the manager’s
  [`.libPaths()`](https://rdrr.io/r/base/libPaths.html);
  [`start()`](https://rdrr.io/r/stats/start.html) errors if the workers
  haven’t started within 60 seconds;
  [`step()`](https://rdrr.io/r/stats/step.html) starts the manager if
  needed; a manager can be started again after
  [`close()`](https://rdrr.io/r/base/connections.html), and every cached
  object is queued again. Reconcile failures are logged with the attempt
  number and the delay before the next try. `controller()` warns about
  `<<-` in a reconcile with `workers > 1`.
- [`kube_patch_status()`](https://ian-flores.github.io/rk8s/reference/kube_patch_status.md)
  checks its `status` argument and returns invisibly;
  `list(field = NULL)` removes that field.
- [`kube_event()`](https://ian-flores.github.io/rk8s/reference/kube_event.md)
  validates `type` and documents that events for cluster-scoped objects
  go to the `"default"` namespace.
- [`use_operator()`](https://ian-flores.github.io/rk8s/reference/use_operator.md)
  pluralizes the kind properly (`Policy` becomes `policies`), its
  Dockerfiles install `mirai`, and the generated `operator.R` logs each
  reconcile and exits cleanly on Ctrl-C.
- [`requeue_after()`](https://ian-flores.github.io/rk8s/reference/requeue.md)
  validates `seconds`.

### Other changes

- The default User-Agent is `rk8s/<installed version>`.
- `Configuration$new()` gains `connect_timeout`, `max_retries`,
  `namespace` and `tls_server_name` arguments.
- Generated model docs no longer have unescaped braces from the OpenAPI
  descriptions.

### Controller building blocks

- `Watch` gains [`open()`](https://rdrr.io/r/base/connections.html),
  `poll(max_wait)` and
  [`close()`](https://rdrr.io/r/base/connections.html): `poll()` returns
  the events that have arrived without blocking for longer than
  `max_wait`, and reconnects from the last resourceVersion when the
  server ends a connection. `stream()` is now built on them. Events
  record their own resourceVersion, so a watch stopped part-way through
  a batch resumes after the last event delivered.
- `Informer` gains [`start()`](https://rdrr.io/r/stats/start.html),
  `poll(max_wait)` and
  [`close()`](https://rdrr.io/r/base/connections.html), so one R process
  can drive several informers from a single loop. `poll()` relists and
  reconciles after 410 Gone. `run()` is now built on them.
- Watches now run on curl’s multi interface instead of a curl
  connection. Opening a connection waited for the first byte of the
  body, and the API server sends none on a resumed watch until there is
  an event, so an informer on a quiet resource could block for about a
  minute (until the next bookmark) each time its watch reconnected.
- New `WorkQueue`: a queue of object keys with client-go’s semantics.
  Keys are de-duplicated, never handed out twice at once (a key re-added
  while in progress is queued again on `done()`), can be delayed with
  `add_after()`, and retried with per-key exponential backoff via
  `add_rate_limited()` / `forget()`.
- New `Manager` for running controllers in R.
  `mgr$controller(ref, reconcile, owns = ...)` watches a primary
  resource and the resources it creates, queues the key of every changed
  object (owned objects queue their controller owner), and calls
  `reconcile(req, k)` for each key. Reconcile returns `NULL` when done,
  [`requeue()`](https://ian-flores.github.io/rk8s/reference/requeue.md)
  to retry with backoff, or `requeue_after(seconds)`; errors are logged
  and retried. `mgr$run()` drives every controller from one loop,
  optionally under leader election (`leader_election = "<lease>"`), and
  `mgr$step()` runs a single pass.
- `mgr$controller(workers = n)` runs up to `n` reconciles at once in
  background R processes (via `mirai`, in Suggests) while the loop keeps
  handling events; one object is still never reconciled twice at the
  same time, and changes made while it runs trigger one more reconcile.
  Workers get their own session from the manager’s connection settings,
  the packages attached in the manager’s session, and the global helper
  functions and values the reconcile refers to.
  [`start()`](https://rdrr.io/r/stats/start.html) waits (up to a minute)
  for the workers to be ready and reports a failed worker setup as an
  error.
- Helpers for reconcile functions:
  [`kube_patch_status()`](https://ian-flores.github.io/rk8s/reference/kube_patch_status.md)
  (merge patch to the `/status` subresource),
  [`set_owner()`](https://ian-flores.github.io/rk8s/reference/set_owner.md)
  (controller owner reference, so owned objects are garbage-collected
  and reconcile their owner),
  [`add_finalizer()`](https://ian-flores.github.io/rk8s/reference/finalizers.md)
  /
  [`remove_finalizer()`](https://ian-flores.github.io/rk8s/reference/finalizers.md)
  /
  [`has_finalizer()`](https://ian-flores.github.io/rk8s/reference/finalizers.md)
  /
  [`is_deleting()`](https://ian-flores.github.io/rk8s/reference/finalizers.md)
  (patches carry the resourceVersion, so a stale read gets a 409 instead
  of a lost update), and
  [`kube_event()`](https://ian-flores.github.io/rk8s/reference/kube_event.md)
  (events shown by `kubectl describe`).
- `Manager$run(health_port =)` (or `$serve_health(port)`) answers
  Kubernetes probes from the loop: `/healthz` is 200 while the loop
  turns, `/readyz` is 200 once running or standing by for the lease.
  While waiting for the lease, a standby manager keeps answering probes
  and now honours `stop_seconds` and
  [`stop()`](https://rdrr.io/r/base/stop.html).
  [`run_as_leader()`](https://ian-flores.github.io/rk8s/reference/run_as_leader.md)
  gains `on_wait`, called instead of
  [`Sys.sleep()`](https://rdrr.io/r/base/Sys.sleep.html) between
  acquisition attempts.
- New
  [`use_operator()`](https://ian-flores.github.io/rk8s/reference/use_operator.md)
  writes a starting point for an operator in R: an `operator.R` that
  runs a `Manager` (in-cluster or locally), a Dockerfile on
  `rocker/r-ver` with `tini` as PID 1 (so SIGTERM stops R promptly and
  leader failover takes about one lease period instead of waiting out
  the termination grace period), and a CRD, RBAC and Deployment with
  probes. An opt-in integration test builds the scaffolded image, runs
  two replicas in kind, and checks reconciling and failover.

### Security

- The typed API classes (`CoreV1Api` and the rest) refuse a path
  parameter that is empty, `"."` or `".."` or contains `"/"`, as the
  verbs do, instead of percent-encoding it: the API server decodes `%2F`
  before routing, so such a name could reach a different endpoint or
  subresource. The `path` of proxy operations and the `logpath` of node
  logs may contain `"/"`, but none of their segments may be `"."` or
  `".."`; their slashes are no longer encoded.
- Client certificates, keys and CAs written from inline kubeconfig data
  (`*-data` fields, and the OIDC issuer CA) are now readable by the
  owner only (mode 0600), like exec plugin credentials already were.
- [`pod_port_forward()`](https://ian-flores.github.io/rk8s/reference/pod_port_forward.md)
  and
  [`kube_port_forward()`](https://ian-flores.github.io/rk8s/reference/kube_port_forward.md)
  now listen on 127.0.0.1 only, as kubectl does. They listened on every
  network interface, so other hosts could reach the pod through your
  credentials, although the docs and log said 127.0.0.1. R can only
  listen on every interface, so rk8s now contains compiled code: a small
  C listener (`src/loopback.c`) bound to 127.0.0.1, which builds on
  Linux, macOS and Windows with no system libraries beyond the C library
  (and `ws2_32` on Windows).
- Names and namespaces are percent-encoded into request paths
  everywhere, and a name or namespace that is empty, `"."`, `".."` or
  contains `"/"` is an error. Before, verbs such as
  [`kube_get()`](https://ian-flores.github.io/rk8s/reference/kube_get.md),
  [`kube_delete()`](https://ian-flores.github.io/rk8s/reference/kube_delete.md)
  and
  [`kube_logs()`](https://ian-flores.github.io/rk8s/reference/kube_logs.md)
  pasted them in as they were, so a name taken from user input such as
  `"../../kube-system/secrets/x"` reached a different endpoint, and a
  `?` in a name added query parameters.
- Printing a `Configuration` shows a summary that hides passwords,
  tokens, OIDC secrets and proxy credentials; it used to print the
  basic-auth password.
- [`pod_exec()`](https://ian-flores.github.io/rk8s/reference/pod_exec.md),
  [`pod_exec_open()`](https://ian-flores.github.io/rk8s/reference/pod_exec_open.md),
  [`pod_port_forward()`](https://ian-flores.github.io/rk8s/reference/pod_port_forward.md)
  and
  [`pod_port_forward_open()`](https://ian-flores.github.io/rk8s/reference/pod_port_forward_open.md)
  now verify the API server’s TLS certificate. They previously used the
  `websocket` package, which accepts any certificate for any hostname,
  so the bearer token could be sent to an impersonating server. They now
  use `nanonext` (\>= 1.10.3, in Suggests instead of `websocket` and
  `later`), verify against the kubeconfig CA (or the system CA bundle)
  and check the hostname. `insecure-skip-tls-verify` is still honoured
  when set.
- Limitations of the new transport, each reported with a clear error
  rather than an insecure connection: client-certificate-only users need
  a token for exec / port-forward, and `tls-server-name` is not
  supported for them (see Breaking changes for `proxy-url` and basic
  auth).
- Sessions gain `pump(timeout)` to dispatch incoming frames without
  blocking for long; `PodPortForwardSession` gains `is_closed()`. Frames
  are dispatched only while `wait()` or `pump()` runs (as before, when
  the `later` event loop had to be run).

### Correctness fixes

- Typed create/replace calls (`AppsV1Api$create_namespaced_deployment()`
  and the other generated write operations) failed with 415 Unsupported
  Media Type: they sent the spec’s `Content-Type: */*` literally.
  Wildcards are now sent as `application/json`.
- [`kube_logs()`](https://ian-flores.github.io/rk8s/reference/kube_logs.md)
  and `CoreV1Api$read_namespaced_pod_log()` failed with 406 Not
  Acceptable (a bare `Accept: text/plain` is refused by the API server);
  `*/*` is now offered as a fallback. Untyped generated operations
  (logs, proxy, …) return text bodies as strings instead of failing to
  parse them as JSON.
- `pod_exec(stdin_data =)` hung until its timeout: the empty stdin frame
  it sent is not an EOF in the `v4.channel.k8s.io` protocol. Exec now
  offers `v5.channel.k8s.io` (Kubernetes 1.29+) and `close_stdin()`
  sends its stream-close message.
- `Watch` now delivers events as they arrive. It previously read the
  stream with a blocking 64 KB
  [`readBin()`](https://rdrr.io/r/base/readBin.html), so small events
  were held until 64 KB accumulated or the server closed the watch.
  Requires httr2 \>= 1.1.0.
- `Watch$stream(timeout_seconds =)`, `kube_watch(timeout_seconds =)` and
  `Informer$run(stop_seconds =)` are now real wall-clock limits.
  Previously the watch reconnected forever after each server timeout, so
  on a quiet resource these calls never returned. `Watch` gains
  `end_reason` (`"stop"`, `"timeout"`, `"gone"`) and `return_on_gone`.
- `Informer` re-lists after 410 Gone and reconciles its cache, firing
  `on_delete` for objects removed while it was disconnected (previously
  they stayed in the cache forever), `on_add` for new ones and
  `on_update` for changed ones. Lists are paged (`page_size`, default
  500).
- [`run_as_leader()`](https://ian-flores.github.io/rk8s/reference/run_as_leader.md)
  can no longer leave two leaders running: `on_started_leading` now
  receives a leader handle and must call `leader$check()` periodically;
  it signals `rk8s_leadership_lost` once the lease is lost or renewals
  stop succeeding, and
  [`run_as_leader()`](https://ian-flores.github.io/rk8s/reference/run_as_leader.md)
  then cleans up and calls `on_stopped_leading()`. Previously nothing
  noticed a lost lease until the callback returned. The background
  renewer now uses the full connection settings (client certificates,
  token files, exec plugins) instead of a bearer token snapshot, which
  failed on cert-only clusters and expired with exec tokens. Lease
  updates no longer round-trip `managedFields`. The lease is released on
  exit (`release_on_exit`), and errors from the callback are re-raised
  after cleanup. Requires `callr`.
- Exec credential plugins (EKS, GKE, AKS/kubelogin, …) work again: every
  call failed in a cache-key helper. They now also receive their input
  in `KUBERNETES_EXEC_INFO` (with `provideClusterInfo` support), keep
  stderr out of the JSON they parse, pass args and env values containing
  spaces or quotes intact, honour client certificate/key credentials,
  include `installHint` and stderr in errors, parse expiry timestamps
  with fractional seconds or offsets, and are re-run once when the API
  server answers 401.
- A kubeconfig user with `tokenFile:` sent the file *path* as its bearer
  token (`$` partial matching read `tokenFile` as `token`).

### New features

- `KUBECONFIG` with several files is merged like kubectl does (first
  definition wins, relative paths resolve per file).
- The context’s `namespace` is read into `Configuration$namespace` and
  used as the default by
  [`kube()`](https://ian-flores.github.io/rk8s/reference/Kube.md) (whose
  `namespace` argument now defaults to `NULL`). In-cluster config reads
  the service account namespace.
- Cluster `proxy-url` and `tls-server-name` are honoured (except by exec
  and port-forward).
- OIDC `auth-provider` users are supported, including id-token refresh;
  `load_kube_config(persist_config = TRUE)` writes refreshed tokens
  back. The removed `gcp`/`azure` auth-providers give an actionable
  error.
- Ordinary requests are retried (`Configuration$max_retries`, default 3)
  with jittered backoff and `Retry-After` support; see Breaking changes
  for which requests. New `Configuration$timeout`.
- `DynamicResource$list()` (and so
  [`kube_list()`](https://ian-flores.github.io/rk8s/reference/kube_list.md))
  fetches all pages.

## rk8s 0.2.1

- [`pod_port_forward()`](https://ian-flores.github.io/rk8s/reference/pod_port_forward.md)
  (local TCP listener) now works against kind/local clusters. Three
  correctness fixes folded together:
  - The bridge child process now references the internal `bridge_one`
    helper as `rk8s:::bridge_one` since callr ships the function body
    into a fresh R process where unexported bindings aren’t injected.
  - The accept loop pumps the websocket event loop via `later::run_now`
    while waiting for incoming TCP connections, instead of busy-spinning
    on `blocking=FALSE` accept.
  - Local connections are accepted in non-blocking mode so `readBin`
    returns immediately with whatever the kernel has buffered. With
    `blocking=TRUE` + `socketSelect`, the local round-trip stretched
    into seconds for short HTTP exchanges on macOS.
- `Watch` no longer hangs on chunks containing exactly one
  newline-terminated event. R’s `strsplit("a\\n", "\\n")` returns
  `c("a")` (drops the trailing empty piece), which previously made the
  buffer-based parser keep waiting for “more”. Now we detect the
  trailing-newline case explicitly. Regression covered by
  `test-watch-buffer.R`.
- New integration tests for exec and port-forward that mint a
  cluster-admin ServiceAccount token via `TokenRequest` so the websocket
  transport (which can’t currently use client-cert auth) is reachable on
  cert-only kubeconfigs like kind. Lives in `tests/integration/helper.R`
  as `mint_token_client()`.

## rk8s 0.2.0

### High-level verb API

- New [`kube()`](https://ian-flores.github.io/rk8s/reference/Kube.md)
  session and idiomatic verbs:
  [`kube_get()`](https://ian-flores.github.io/rk8s/reference/kube_get.md),
  [`kube_list()`](https://ian-flores.github.io/rk8s/reference/kube_list.md),
  [`kube_apply()`](https://ian-flores.github.io/rk8s/reference/kube_apply.md),
  [`kube_delete()`](https://ian-flores.github.io/rk8s/reference/kube_delete.md),
  [`kube_scale()`](https://ian-flores.github.io/rk8s/reference/kube_scale.md),
  [`kube_logs()`](https://ian-flores.github.io/rk8s/reference/kube_logs.md),
  [`kube_watch()`](https://ian-flores.github.io/rk8s/reference/kube_watch.md),
  for everyday work without the generated model classes.
- Resource refs accept any of: kind alias (`"pod"`, `"po"`, `"pods"`),
  `"kind/name"` (`"deployment/nginx"`), explicit `"apiVersion:Kind"`, or
  `c(apiVersion, Kind)`. Built-in alias table covers the common kubectl
  shortcodes (`po`, `svc`, `deploy`, `sts`, `ds`, `rs`, `cm`, `sa`,
  `pv`, `pvc`, `ing`, `netpol`, `hpa`, `pdb`, `sc`, `crd`, …).
- [`as.data.frame()`](https://rdrr.io/r/base/as.data.frame.html) method
  for `rk8s_list` returns a tabular view (namespace / name / kind / age
  / status), so `kube_get(k, "pods")` is directly viewable.
- [`kube_apply()`](https://ian-flores.github.io/rk8s/reference/kube_apply.md)
  is server-side apply (`Content-Type: application/apply-patch+yaml`) by
  default, with `force = TRUE` conflict resolution and a configurable
  `field_manager`.

### Pod exec and port-forward (WebSocket)

- New
  [`pod_exec_open()`](https://ian-flores.github.io/rk8s/reference/pod_exec_open.md)
  /
  [`pod_exec()`](https://ian-flores.github.io/rk8s/reference/pod_exec.md)
  and `PodExecSession`. Speaks `v4.channel.k8s.io` over WebSocket,
  demuxes stdin/stdout/stderr/error/ resize channels, surfaces the
  kubelet’s exit code.
- New
  [`pod_port_forward_open()`](https://ian-flores.github.io/rk8s/reference/pod_port_forward_open.md)
  and `PodPortForwardSession`. Same subprotocol; per-port
  [`write()`](https://rdrr.io/r/base/write.html) / `on_data()` API
  matching the Python client’s design (no local TCP listener required).
- Both depend on the `websocket` package (Suggests). Bearer-token auth
  only; client-cert auth over WebSocket is not yet supported.

### Generated layer fixes

- The generator now resolves `$ref` parameters against `spec$parameters`
  before emitting signatures. Prior versions silently dropped
  `namespace`, `body`, `fieldManager`, `force`, and other shared
  parameters from every namespaced operation, which made most generated
  `*_namespaced_*` methods unusable. All 944 operations regenerated.
- PATCH methods now accept an optional `content_type` argument,
  defaulting to the spec’s first `consumes` entry. Pass
  `application/apply-patch+yaml` for server-side apply, or
  `application/json-patch+json` for RFC 6902 patches.
- Argument-name collisions in mixed-`in` operations (notably
  `connect_*_namespaced_pod_proxy_with_path`, where `path` is both a
  path and a query parameter) are disambiguated with a `_query` /
  `_header` / `_body` suffix while preserving the wire key.

### Other changes

- Windows: relaxed the URL-assertion in `test-client-request.R` to
  decode the query before comparing, fixing a Windows-only failure
  caused by httr2’s platform-dependent percent-encoding of `=`.
- Vignette and README rewritten to lead with the verb API; the typed
  layer is documented as a drop-down for advanced cases.
- Integration test suite under `tests/integration/` running against a
  kind cluster, gated on `RK8S_E2E=1`. New
  `.github/workflows/integration.yaml` runs it on push and PR.

## rk8s 0.1.0

Initial release.

### Runtime

- `Configuration` + `ApiClient`: transport, auth (bearer, basic,
  client-cert, token-file, exec plugin), TLS, JSON (de)serialization,
  typed error translation.
- [`load_kube_config()`](https://ian-flores.github.io/rk8s/reference/load_kube_config.md),
  [`load_incluster_config()`](https://ian-flores.github.io/rk8s/reference/load_incluster_config.md),
  [`list_kube_config_contexts()`](https://ian-flores.github.io/rk8s/reference/list_kube_config_contexts.md),
  [`new_client_from_config()`](https://ian-flores.github.io/rk8s/reference/new_client_from_config.md):
  match the semantics of `kubernetes.config` in the Python client.
- `Watch`: streaming line-delimited JSON with 410-Gone resume.
- `Informer` + `Lister`: client-go-style shared cache, initial list plus
  watch with per-handler add/update/delete events.
- `DynamicClient` / `DynamicResource`: discovery-backed CRUD for
  CustomResources and any untyped resource.
- [`run_as_leader()`](https://ian-flores.github.io/rk8s/reference/run_as_leader.md):
  leader election against a `coordination.k8s.io/v1` Lease, with
  optional `callr`-driven background renewer.
- `ApiException` + `rk8s_api_error` condition class.
- [`create_from_yaml()`](https://ian-flores.github.io/rk8s/reference/create_from_yaml.md),
  [`parse_quantity()`](https://ian-flores.github.io/rk8s/reference/parse_quantity.md).

### Generated API surface (Kubernetes 1.31 OpenAPI)

- 62 typed API classes (`CoreV1Api`, `AppsV1Api`, `BatchV1Api`,
  `NetworkingV1Api`, `RbacAuthorizationV1Api`, …) covering 944
  operations.
- 635 model classes (`V1Pod`, `V1Deployment`, `V1ConfigMap`, …) with
  `to_list()` / `from_list()` JSON round-tripping.
- Unstructured scalar types (`IntOrString`, `Quantity`, `Time`,
  `MicroTime`, `FieldsV1`, `RawExtension`, `JSON`, `Patch`,
  `JSONSchemaPropsOr*`) emitted as thin value wrappers.
- JSON-schema meta keys (`$ref`, `$schema`) mangled to `_ref`, `_schema`
  on the R side while preserving the literal JSON key on the wire.

### Generator

- `tools/gen/generate.R` + `tools/gen/lib.R`: reads a Kubernetes OpenAPI
  v2 swagger.json and writes `R/gen_model_*.R` and `R/gen_api_*.R`.
  Idempotent; NAMESPACE exports are managed between sentinel lines.
