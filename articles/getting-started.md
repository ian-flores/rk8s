# Getting started with rk8s

This guide walks through the parts of rk8s you’ll use most: connecting,
the verbs, watches and informers, exec and port-forward, leader
election, controllers, and the generated API underneath. None of the
code runs when the vignette is built, since it needs a cluster. The
examples assume a pod called `nginx-abc` and, once you get to the apply
section, a Deployment called `nginx`.

## Installing

``` r

# install.packages("remotes")
remotes::install_github("ian-flores/rk8s")
```

## Connecting

``` r

library(rk8s)
k <- kube()                                   # $KUBECONFIG or ~/.kube/config
k                                             # context, server, namespace, user
# k <- kube(context = "my-dev")
# k <- kube(config_file = "~/configs/prod.yaml")
# k <- kube(namespace = "my-app")             # override the context namespace
```

From a pod running as a ServiceAccount:

``` r

k <- kube(client = ApiClient$new(load_incluster_config()))
```

[`kube()`](https://ian-flores.github.io/rk8s/reference/Kube.md) calls
[`load_kube_config()`](https://ian-flores.github.io/rk8s/reference/load_kube_config.md),
which handles the kubeconfig features you’re likely to meet.
`KUBECONFIG` can list several files; they’re merged and the first
definition of a name wins. Each context’s default namespace is used.
Users can authenticate with a token or token file, basic auth, or a
client certificate (inline, or a file path relative to the kubeconfig it
appears in). Exec plugins work too: EKS’s `aws-iam-authenticator`, GKE’s
`gke-gcloud-auth-plugin`, AKS’s `kubelogin` and any OIDC helper. So does
the older `oidc` auth-provider, including refreshing its token. Clusters
can set `proxy-url`, `tls-server-name` and `insecure-skip-tls-verify`.
Exec and port-forward support fewer of these; see [Exec and
port-forward](#exec-and-port-forward).
[`list_kube_config_contexts()`](https://ian-flores.github.io/rk8s/reference/list_kube_config_contexts.md)
returns the contexts as a data frame.

Each ordinary request has a 30-second time limit, 5 seconds of it for
connecting. Watches, followed logs, exec and port-forward have none.
Requests are retried up to 3 times when that is safe: reads on 429, on
server errors (500 to 504) and on dropped connections; PUT, DELETE and
server-side apply on 429 and dropped connections. POST and other patches
are never retried, since a retry could apply them twice. Change the
limits with
[`kube()`](https://ian-flores.github.io/rk8s/reference/Kube.md), and
turn on `options(rk8s.verbose = TRUE)` to see each retry:

``` r

k <- kube(timeout = 120, max_retries = 5)
```

`kube_version(k)` shows the cluster’s Kubernetes version next to the
release rk8s’s generated classes come from. They don’t need to match:
the verbs reach whatever the cluster serves, and the generated classes
keep fields from newer releases when you read and write objects.

## The verbs

You can refer to a resource type in several ways:

- by name, the way kubectl takes it: plural (`"pods"`), singular
  (`"pod"`), short name (`"po"`, `"deploy"`, `"svc"`), kind
  (`"Deployment"`), or qualified by group (`"deployments.apps"`)
- with a name attached: `"deployment/nginx"`
- by API version and kind: `"apps/v1:Deployment"`, or
  `"apps/v1:Deployment/nginx"` with a name
- as a vector: `c("apps/v1", "Deployment")`

Names rk8s doesn’t know, custom resources included, are looked up
through API discovery.
[`kube_resources()`](https://ian-flores.github.io/rk8s/reference/kube_resources.md)
shows what the cluster serves, like `kubectl api-resources`. A typo
raises an `rk8s_unknown_resource` error that suggests close matches.

``` r

r <- kube_resources(k)
r[r$group == "apps", c("name", "short_names", "kind", "namespaced")]
```

The verbs work in the session’s namespace (`k$namespace`) unless you
pass `namespace`. When listing or watching, `namespace = NULL` means all
namespaces.

### Getting and listing

``` r

kube_get(k, "pods", namespace = "default")              # list
kube_get(k, "pod", "nginx-abc")                          # single
kube_get(k, "deployment/nginx")                          # alt syntax
kube_get(k, "pods", label_selector = "app=nginx")
kube_get(k, "apps/v1:Deployment", "nginx")               # explicit version
kube_get(k, "pods", namespace = NULL)                    # all namespaces
kube_get(k, "configmap/maybe", missing_ok = TRUE)        # NULL if absent
```

You get back an `rk8s_object` for a single resource and an `rk8s_list`
for a collection.
[`kube_list()`](https://ian-flores.github.io/rk8s/reference/kube_list.md)
always returns a list, even when the reference names one object. Both
fetch every page of a large collection. Each item in a list has its
`kind` and `apiVersion` filled in, so you can pass it straight to
functions such as
[`kube_patch_status()`](https://ian-flores.github.io/rk8s/reference/kube_patch_status.md).
Printing an object leaves out `metadata$managedFields`. To look at a
list as a table, use
[`as.data.frame()`](https://rdrr.io/r/base/as.data.frame.html):

``` r

pods <- kube_get(k, "pods")
head(as.data.frame(pods))
#>     namespace                    name kind     age   status
#> 1     default                  nginx-1  Pod    12m  Running
#> 2     default                  nginx-2  Pod    12m  Running
#> 3 kube-system          coredns-abc-xyz  Pod      4h  Running
```

### Applying

[`kube_apply()`](https://ian-flores.github.io/rk8s/reference/kube_apply.md)
does a server-side apply. Give it a file, a YAML or JSON string, an R
list, or one of the generated model objects. A YAML string can hold
several documents, and each goes to the right endpoint:

``` r

# From a file
kube_apply(k, "deployment.yaml")

# From an R list
kube_apply(k, list(
  apiVersion = "v1", kind = "ConfigMap",
  metadata = list(name = "demo"),
  data = list(hello = "world")
))

# From a multi-doc YAML string
kube_apply(k, "
apiVersion: v1
kind: ConfigMap
metadata: {name: demo-cm}
data: {greeting: hello}
---
apiVersion: v1
kind: Service
metadata: {name: demo-svc}
spec:
  selector: {app: demo}
  ports: [{port: 80, targetPort: 8080}]
")

# Take ownership of fields another manager set (server-side apply force):
kube_apply(k, "deployment.yaml", force = TRUE)
```

Changes are recorded under the field manager `"rk8s"` unless you pass
`field_manager`. If another field manager (often `kubectl` or a
controller) owns a field you set, the apply fails with an
`rk8s_conflict` error; `force = TRUE` takes the field over.

In a manifest built in R, a length-one vector is sent as a single value.
Fields that Kubernetes expects to be arrays need
[`list()`](https://rdrr.io/r/base/list.html) or
[`I()`](https://rdrr.io/r/base/AsIs.html):

``` r

kube_apply(k, list(
  apiVersion = "v1", kind = "Pod",
  metadata = list(name = "sleeper"),
  spec = list(containers = list(list(
    name = "main", image = "busybox",
    command = list("sleep"), args = I("3600")
  )))
))
```

YAML sequences are always arrays, so `command: ["sleep"]` needs nothing
special. ConfigMap and Secret `data` values are converted to strings
before sending (`TRUE` becomes `"true"`), and an `NA` value is an error.

### Creating and patching

[`kube_create()`](https://ian-flores.github.io/rk8s/reference/kube_create.md)
is a plain create: it fails with an `rk8s_conflict` error if the object
already exists.
[`kube_patch()`](https://ian-flores.github.io/rk8s/reference/kube_patch.md)
changes part of an object without sending all of it:

``` r

kube_create(k, list(
  apiVersion = "v1", kind = "ConfigMap",
  metadata = list(name = "settings"), data = list(mode = "fast")
))

# JSON merge patch (the default)
kube_patch(k, "configmap/settings", patch = list(data = list(mode = "slow")))

# Strategic merge patch, for built-in kinds
kube_patch(k, "deployment/nginx", type = "strategic", patch = list(
  spec = list(template = list(spec = list(containers = list(
    list(name = "nginx", image = "nginx:1.27"))))))
)

# JSON patch (RFC 6902)
kube_patch(k, "deployment/nginx", type = "json",
           patch = list(op = "replace", path = "/spec/replicas", value = 2))
```

### Scaling, logs, watching and deleting

``` r

kube_scale(k, "deployment/nginx", 5)
kube_scale(k, "statefulset", replicas = 3, name = "postgres")

cat(kube_logs(k, "nginx-abc", tail = 50))
cat(kube_logs(k, "deployment/nginx", tail = 50))   # picks one of its pods
kube_logs(k, "nginx-abc", container = "sidecar", follow = TRUE)
kube_logs(k, "deployment/nginx", follow = TRUE, on_line = function(line) {
  message(line)
  !grepl("shutting down", line)   # FALSE stops following
})

w <- kube_watch(k, "pods",
  on_event = function(type, obj) {
    message(type, " ", obj$metadata$name)
    TRUE  # keep watching; return FALSE to stop
  },
  timeout_seconds = 30
)
w$end_reason   # "stop", "timeout" or "gone" (resourceVersion too old)

kube_delete(k, "pod", "nginx-abc")
kube_delete(k, "deployment/nginx", grace_period = 0)
```

`timeout_seconds` is measured on the clock. The API server ends watches
on its own schedule; rk8s reconnects when that happens and returns once
your time is up. An error inside `on_event` ends the watch and is raised
again; pass `on_error = "warn"` to report it as a warning and carry on.

### Custom resources

Custom resources need no setup. Once the CRD is installed, the verbs
take its plural, singular or short name, or `"group/version:Kind"`. A
small loop over a made-up `Foo` resource looks like this:

``` r

foos <- kube_list(k, "foos", namespace = "default")
for (f in foos$items) {
  if (!isTRUE(f$status$ready)) {
    kube_patch_status(k, f, list(ready = TRUE))
  }
}
```

[`kube_patch_status()`](https://ian-flores.github.io/rk8s/reference/kube_patch_status.md)
writes to the `/status` subresource, which a CRD has when it declares
`subresources: {status: {}}`. With that subresource, the server ignores
`status` in an apply or patch of the main object, so
[`kube_apply()`](https://ian-flores.github.io/rk8s/reference/kube_apply.md)
can’t set it. Without it, status is an ordinary field and
[`kube_apply()`](https://ian-flores.github.io/rk8s/reference/kube_apply.md)
is how you write it. For a full controller, see
[`vignette("operators")`](https://ian-flores.github.io/rk8s/articles/operators.md).

## Informers

Listing everything on every pass gets expensive. An informer lists once,
then keeps a local copy current from a watch and calls your handlers as
things change. If the watch falls too far behind, the API server answers
410 Gone; the informer then lists again, works out what changed while it
was away, and fires `on_delete` for anything that disappeared.

``` r

inf <- kube_informer(k, "pods", namespace = "default")
inf$add_event_handler(
  on_add    = function(obj) message("add: ", obj$metadata$name),
  on_update = function(old, new) {
    if (!identical(old$status$phase, new$status$phase))
      message(new$metadata$name, ": ",
              old$status$phase, " -> ", new$status$phase)
  },
  on_delete = function(obj) message("gone: ", obj$metadata$name)
)
inf$run(stop_seconds = 120)

pods <- inf$lister()
pods$get("nginx-abc", namespace = "default")   # cache lookup, no API call
pods$list()
```

An error in a handler stops the informer and is raised from `$run()`;
`kube_informer(..., on_error = "warn")` turns it into a warning instead.
`Informer$new()` takes a raw collection path if you need one. The pieces
underneath, `Watch`, `Lister` and `WorkQueue`, are exported too, for a
loop of your own; a `Manager` (see [Controllers](#controllers)) puts
them together for you.

## Exec and port-forward

[`kube_exec()`](https://ian-flores.github.io/rk8s/reference/kube_exec.md)
runs a command and gives you its output and exit code:

``` r

r <- kube_exec(k, "nginx-abc", c("ls", "-la", "/"))
cat(r$stdout)
r$exit_code

# With stdin
kube_exec(k, "nginx-abc", "cat", stdin_data = "hi\n")$stdout

# Shell syntax needs a shell
kube_exec(k, "nginx-abc", c("sh", "-c", "ls / | wc -l"))$stdout
```

The command is a vector of arguments, one element each. A command that
runs and exits non-zero is not an error; you get its exit code. A
command that can’t be started (say, the executable isn’t in the image)
raises an `rk8s_exec_error`, and a missing pod raises `rk8s_not_found`
before any WebSocket is opened. In a pod with several containers, pass
`container` unless the pod names a default one.

For something interactive,
[`pod_exec_open()`](https://ian-flores.github.io/rk8s/reference/pod_exec_open.md)
returns a `PodExecSession` you can write to with `write_stdin()` and
read from with `on_stdout()`. Output only arrives while `wait()` or
`pump()` is running.

[`kube_port_forward()`](https://ian-flores.github.io/rk8s/reference/kube_port_forward.md)
works like `kubectl port-forward`:

``` r

fwd <- kube_port_forward(k, "nginx-abc", "8080:80")   # or just 80 for a random local port
httr2::request("http://127.0.0.1:8080") |> httr2::req_perform()
fwd$log()     # what the bridge has logged
fwd$close()
```

The bridge runs in a background R process (via `callr`). Each local
connection opens its own WebSocket to the pod, so one that fails, for
instance while the pod restarts, is logged and the bridge keeps
accepting. To speak the port-forward protocol yourself, without a local
port,
[`pod_port_forward_open()`](https://ian-flores.github.io/rk8s/reference/pod_port_forward_open.md)
returns a `PodPortForwardSession`: send bytes with `write(port, bytes)`
and receive them with `on_data(port, fn)`.

[`kube_exec()`](https://ian-flores.github.io/rk8s/reference/kube_exec.md)
and
[`kube_port_forward()`](https://ian-flores.github.io/rk8s/reference/kube_port_forward.md)
are the session forms of
[`pod_exec()`](https://ian-flores.github.io/rk8s/reference/pod_exec.md)
and
[`pod_port_forward()`](https://ian-flores.github.io/rk8s/reference/pod_port_forward.md),
which take the namespace and pod name as separate arguments. All of them
need the `nanonext` package. They check the API server’s certificate
against the CA in your kubeconfig (or the system’s, if the kubeconfig
has none), and they log in with a bearer token. Which kubeconfig users
work:

| User authenticates with | Exec and port-forward |
|----|----|
| `token`, `tokenFile` | yes |
| exec plugin (EKS, GKE, AKS and others) | yes |
| `oidc` auth-provider | yes |
| in-cluster ServiceAccount | yes |
| client certificate | no, use [`kube_token()`](https://ian-flores.github.io/rk8s/reference/kube_token.md) |
| basic auth | no, use [`kube_token()`](https://ian-flores.github.io/rk8s/reference/kube_token.md) |

A cluster `proxy-url` or `tls-server-name` isn’t supported for them
either. These cases raise an `rk8s_config_error` before anything is
sent.

Kind, minikube and kubeadm give their default user a client certificate.
With those, mint a token for a ServiceAccount and use the session
[`kube_token()`](https://ian-flores.github.io/rk8s/reference/kube_token.md)
returns:

``` r

# once:
#   kubectl create serviceaccount rk8s-dev
#   kubectl create rolebinding rk8s-dev --clusterrole=edit \
#     --serviceaccount=default:rk8s-dev
kt <- kube_token(k, "rk8s-dev", namespace = "default")
kube_exec(kt, "nginx-abc", c("nginx", "-v"))
```

[`kube_token()`](https://ian-flores.github.io/rk8s/reference/kube_token.md)
uses the TokenRequest API, the same call as `kubectl create token`. The
token lasts an hour unless you pass `duration` (in seconds; the API
server may cap it) and is not renewed, so call
[`kube_token()`](https://ian-flores.github.io/rk8s/reference/kube_token.md)
again when it runs out. A port-forward bridge started from such a
session stops working at that point too.

## Leader election

When you run more than one replica of a controller, you want only one of
them doing the work:

``` r

run_as_leader(
  k,
  lease_name = "my-controller",
  lease_namespace = "kube-system",
  identity = paste0(Sys.info()[["nodename"]], "-", Sys.getpid()),
  on_started_leading = function(leader) {
    message("leading")
    repeat {
      leader$check()      # signals once leadership is lost
      reconcile_once()
      Sys.sleep(5)
    }
  },
  on_stopped_leading = function() message("stopped leading")
)
```

While your callback runs, a background process (started with `callr`)
keeps renewing the lease. If another replica takes the lease, or
renewals keep failing, the next `leader$check()` signals an
`rk8s_leadership_lost` condition.
[`run_as_leader()`](https://ian-flores.github.io/rk8s/reference/run_as_leader.md)
catches it, releases the lease and calls `on_stopped_leading`. Call
`leader$check()` at least once per `renew_deadline_seconds`; that’s what
keeps two replicas from acting as leader at the same time. If you’d
rather test than be interrupted, `leader$is_leader()` returns `TRUE` or
`FALSE`.

## Controllers

A `Manager` combines the parts above. It keeps an informer per resource,
queues each object that changes, and calls your reconcile function with
its name. The function reads the object and makes the cluster match it:

``` r

reconcile <- function(req, k) {
  site <- kube_get(k, "example.com/v1:Site", req$name,
                   namespace = req$namespace, missing_ok = TRUE)
  if (is.null(site)) return(NULL)            # deleted: nothing to do

  config <- list(apiVersion = "v1", kind = "ConfigMap",
                 metadata = list(name = paste0(req$name, "-spec")),
                 data = list(domain = site$spec$domain))
  kube_apply(k, set_owner(config, site), force = TRUE)
  kube_patch_status(k, site, list(observedGeneration = site$metadata$generation))
  kube_event(k, site, "Reconciled", "ConfigMap up to date")
  NULL
}

mgr <- Manager$new(k)
mgr$controller("example.com/v1:Site", owns = "configmaps",
               reconcile = reconcile)
mgr$run(stop_seconds = 60)
```

- [`set_owner()`](https://ian-flores.github.io/rk8s/reference/set_owner.md)
  makes the ConfigMap belong to the `Site`: it is deleted with the
  `Site`, and because the controller `owns` ConfigMaps, a change to it
  reconciles the `Site` again.
- Return `NULL` when the object is as it should be,
  [`requeue()`](https://ian-flores.github.io/rk8s/reference/requeue.md)
  to try again with backoff, or `requeue_after(300)` to look again in
  five minutes. An error is logged and retried.
- [`add_finalizer()`](https://ian-flores.github.io/rk8s/reference/finalizers.md),
  [`is_deleting()`](https://ian-flores.github.io/rk8s/reference/finalizers.md)
  and
  [`remove_finalizer()`](https://ian-flores.github.io/rk8s/reference/finalizers.md)
  let you clean up things outside the cluster before an object goes
  away.
- `mgr$controller(workers = 4)` runs up to four reconciles at once, in
  `mirai` workers.
- `mgr$run(leader_election = "site-operator", health_port = 8081L)`
  holds a Lease so only one replica works, and answers `/healthz` and
  `/readyz` for the pod’s probes.
- `mgr$step()` runs one pass at a time, which helps when debugging a
  reconcile.

[`use_operator()`](https://ian-flores.github.io/rk8s/reference/use_operator.md)
writes a whole project around this: the controller, a CRD, RBAC, a
Dockerfile and a Deployment.
[`vignette("operators")`](https://ian-flores.github.io/rk8s/articles/operators.md)
walks through it, from an empty directory to replicas running in a
cluster.

## Errors

Every error rk8s raises is a condition that inherits from `rk8s_error`,
with a more specific class you can catch by name. When the API server
returns an error, the class says which:

| Class | Status |
|----|----|
| `rk8s_unauthorized` | 401 |
| `rk8s_forbidden` | 403 |
| `rk8s_not_found` | 404 |
| `rk8s_conflict` | 409 (already exists, stale `resourceVersion`, apply conflict) |
| `rk8s_gone` | 410 (expired `resourceVersion`) |
| `rk8s_invalid` | 422 (validation failed) |
| `rk8s_too_many_requests` | 429 |
| `rk8s_server_error` | 5xx |

Each also has the class `rk8s_http_<code>` (for example `rk8s_http_404`)
and `rk8s_api_error`. The condition carries `status`, `reason` (such as
`"NotFound"`), `body` (the parsed `Status`) and `path`.

``` r

pod <- tryCatch(kube_get(k, "pod", "nope"), rk8s_not_found = function(e) NULL)

e <- tryCatch(kube_get(k, "pod", "nope"), rk8s_api_error = function(e) e)
e$status; e$reason; e$path
```

Catch the specific class rather than `rk8s_api_error`, so a 403 from a
missing permission isn’t mistaken for “not there”.

Failures that aren’t HTTP errors have classes too:

- `rk8s_connection_error`: the API server couldn’t be reached, or the
  request timed out. Fields `host` and `curl_message`.
- `rk8s_config_error`: the kubeconfig is missing, malformed, or names a
  context that doesn’t exist (the message lists the ones that do).
- `rk8s_unknown_resource`: no resource matches the name; `suggestions`
  holds close matches.
- `rk8s_namespace_required`: a single-object call on a namespaced
  resource had no namespace to use.
- `rk8s_exec_error`: an exec credential plugin failed, or a command run
  with
  [`kube_exec()`](https://ian-flores.github.io/rk8s/reference/kube_exec.md)
  couldn’t be started.

Errors from invalid arguments are ordinary R errors.
[`?"rk8s-conditions"`](https://ian-flores.github.io/rk8s/reference/rk8s-conditions.md)
documents every class and field.

## Troubleshooting

- **A custom resource isn’t found.** Check that its CRD is installed and
  `Established` (`kubectl get crd`) and that it shows up in
  `kube_resources(k)`. rk8s re-runs discovery once when a name isn’t
  found, so a CRD installed during the session is picked up.
- **403 Forbidden.** The server’s message names the user and the verb
  and resource it was refused. `kubectl auth can-i` checks the same
  thing.
- **Exec or port-forward refuses a client certificate.** Use
  [`kube_token()`](https://ian-flores.github.io/rk8s/reference/kube_token.md).
- **The server rejects an array field (“expected list”).** A length-one
  vector in an R manifest went out as a single value; wrap it in
  [`list()`](https://rdrr.io/r/base/list.html) or
  [`I()`](https://rdrr.io/r/base/AsIs.html).
- **On Windows, “certificate chain was issued by an authority that is
  not trusted”.** R’s curl uses Windows’ Schannel TLS by default, which
  ignores the cluster CA in your kubeconfig. Add
  `CURL_SSL_BACKEND=openssl` to your `.Renviron`
  (`usethis::edit_r_environ()`) and restart R, or import the cluster CA
  into the Windows certificate store. The same setting fixes “Schannel
  cannot use” client-certificate errors.
- **Requests hang, then fail after 30 seconds.** The server address is
  unreachable from here. `print(k)` shows which one the session uses.

## The generated API

The verbs cover common work. For everything else there are the generated
classes, one per API group and version, with methods named after the
official Python client’s. They all take the session’s `ApiClient`:

``` r

# Typed:
core <- CoreV1Api$new(k$client)
pods <- V1PodList$from_list(core$list_pod_for_all_namespaces())

# Or build a typed model explicitly:
dep <- V1Deployment$new(
  api_version = "apps/v1", kind = "Deployment",
  metadata = V1ObjectMeta$new(name = "nginx"),
  spec = V1DeploymentSpec$new(
    replicas = 3L,
    selector = V1LabelSelector$new(match_labels = list(app = "nginx")),
    template = V1PodTemplateSpec$new(
      metadata = V1ObjectMeta$new(labels = list(app = "nginx")),
      spec = V1PodSpec$new(containers = list(
        V1Container$new(name = "nginx", image = "nginx:1.25"))))))
AppsV1Api$new(k$client)$create_namespaced_deployment(
  namespace = "default", body = dep)
```

Between the verbs and the typed classes sits `DynamicClient`, which the
verbs use themselves (`k$dynamic`). It reaches any resource, custom ones
included, without generated classes:

``` r

foos <- k$dynamic$resource("example.com/v1", "Foo")
foos$list(namespace = "default")
foos$get("my-foo", namespace = "default")
```

A few smaller helpers:

``` r

parse_quantity(c("100m", "256Mi", "1.5Gi"))   # 0.1, 268435456, 1610612736
client <- new_client_from_config(context = "my-dev")   # an ApiClient
create_from_yaml(client, yaml_file = "manifest.yaml")  # create each document
```

## Regenerating for a newer Kubernetes

The generated code comes from the OpenAPI spec in `tools/gen/spec/`. To
move to another release, run `tools/gen/bump-spec.sh`:

``` bash
tools/gen/bump-spec.sh 1.38
Rscript -e 'roxygen2::roxygenise()'
R CMD build .
```

It downloads that release’s spec, writes the tables the classes are
built from (`R/gen_tables.R`) and a help page per class, updates the
generated part of NAMESPACE (the lines between the sentinel comments),
and lists the classes added and removed.
