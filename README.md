# rk8s

[![R-CMD-check](https://github.com/ian-flores/rk8s/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/ian-flores/rk8s/actions/workflows/R-CMD-check.yaml)

A Kubernetes client for R.

```r
library(rk8s)
k <- kube()
kube_get(k, "pods")
```

rk8s reads your kubeconfig the way kubectl does, so if `kubectl get pods`
works, so does the code above.

Most of the time you'll use the verbs: `kube_get()`, `kube_apply()`,
`kube_create()`, `kube_patch()`, `kube_delete()`, `kube_scale()`,
`kube_logs()`, `kube_watch()`, `kube_exec()` and `kube_port_forward()`.
They take manifests as YAML or plain R lists. Behind them is a client
generated from the Kubernetes 1.31 OpenAPI spec (`CoreV1Api`, `V1Pod` and
so on, 944 operations in all) for anything the verbs don't cover.

For controllers and operators there are watches, an informer cache,
leader election on a Lease, and a `Manager` that runs your reconcile
function for each changed object. `use_operator()` writes a project to
start from.

## Installation

rk8s isn't on CRAN yet. Install it from GitHub:

```r
remotes::install_github("ian-flores/rk8s")
```

Some features need packages that aren't installed with it:

| Feature | Needs |
|---|---|
| `kube_exec()`, `pod_exec()` | `nanonext` |
| `kube_port_forward()`, `pod_port_forward()` | `nanonext` and `callr` |
| Leader election (`run_as_leader()`, `Manager$run(leader_election =)`) | `callr` |
| Parallel reconciles (`Manager$controller(workers =)`) | `mirai` |

## Usage

`kube()` uses `$KUBECONFIG` (or `~/.kube/config`) and the current context.
Its `context`, `config_file` and `namespace` arguments change that.
Printing the session shows which cluster, namespace and user it uses.

```r
k <- kube()
k

kube_apply(k, "
  apiVersion: apps/v1
  kind: Deployment
  metadata: {name: nginx}
  spec:
    replicas: 3
    selector: {matchLabels: {app: nginx}}
    template:
      metadata: {labels: {app: nginx}}
      spec:
        containers: [{name: nginx, image: nginx:1.25}]
")

kube_get(k, "deployment/nginx")
as.data.frame(kube_get(k, "pods"))

kube_scale(k, "deployment/nginx", 5)
kube_patch(k, "deployment/nginx",
           patch = list(metadata = list(labels = list(team = "web"))))
cat(kube_logs(k, "deployment/nginx", tail = 50))
kube_delete(k, "deployment/nginx")
```

`kube_apply()` does a server-side apply, and also takes a file path or an
R list. `kube_create()` is a plain create that fails if the object
exists.

```r
kube_apply(k, "deployment.yaml")
kube_apply(k, list(
  apiVersion = "v1", kind = "ConfigMap",
  metadata = list(name = "demo"),
  data = list(hello = "world")
))
```

In a manifest built in R, a length-one vector is sent as a single value,
not an array. Write fields that Kubernetes expects as arrays with
`list()` or `I()`: `command = list("sh")`, `args = I("-c")`. YAML
sequences are always arrays, so `command: ["sh"]` needs nothing special.

You can name a resource the way kubectl does: `"pods"`, `"pod"`, `"po"`,
`"Deployment"`, `"deployments.apps"`, or, for a custom resource, its
plural, singular or short name (`"sites"`). Add `/name` for one object
(`"deployment/nginx"`). The explicit forms `"apps/v1:Deployment"` and
`c("apps/v1", "Deployment")` work too. Names rk8s doesn't know are looked
up through API discovery; `kube_resources(k)` lists everything the
cluster serves.

The verbs use the session's namespace unless you pass `namespace`.
`namespace = NULL` means all namespaces when listing or watching.

### Watching

```r
kube_watch(k, "pods", timeout_seconds = 30, on_event = function(type, obj) {
  message(type, " ", obj$metadata$name)
  TRUE   # return FALSE to stop
})
```

An error in `on_event` ends the watch and is raised again; pass
`on_error = "warn"` to turn it into a warning and keep going.

For a controller you usually want an informer instead. It lists once,
keeps a local copy up to date from a watch, and calls your handlers:

```r
inf <- kube_informer(k, "deployments", namespace = "default")

inf$add_event_handler(
  on_add    = function(obj) message("add: ", obj$metadata$name),
  on_update = function(old, new) message("update: ", new$metadata$name),
  on_delete = function(obj) message("delete: ", obj$metadata$name))

inf$run(stop_seconds = 120)
inf$lister()$get("nginx", namespace = "default")
```

### Leader election

If you run several copies of a controller, only one should act at a
time:

```r
run_as_leader(k,
  lease_name = "my-controller",
  lease_namespace = "kube-system",
  identity = paste0(Sys.info()[["nodename"]], "-", Sys.getpid()),
  on_started_leading = function(leader) {
    repeat {
      leader$check()
      reconcile_once()
      Sys.sleep(5)
    }
  },
  on_stopped_leading = function() message("stopped"))
```

A background process keeps renewing the lease. `leader$check()` throws as
soon as the lease is lost, which ends your loop before another replica
takes over, so call it often. `Manager$run(leader_election =)` does this
for you; see `vignette("operators")`.

### Controllers and operators

A `Manager` runs a reconcile function for each object that changes. The
function looks at the object and makes the cluster match it:

```r
reconcile <- function(req, k) {
  site <- kube_get(k, "example.com/v1:Site", req$name,
                   namespace = req$namespace, missing_ok = TRUE)
  if (is.null(site)) return(NULL)

  config <- list(apiVersion = "v1", kind = "ConfigMap",
                 metadata = list(name = paste0(req$name, "-spec")),
                 data = list(domain = site$spec$domain))
  kube_apply(k, set_owner(config, site), force = TRUE)
  kube_patch_status(k, site, list(observedGeneration = site$metadata$generation))
  kube_event(k, site, "Reconciled", "ConfigMap up to date")
  NULL                       # or requeue(), or requeue_after(300)
}

mgr <- Manager$new(k)
mgr$controller("example.com/v1:Site", owns = "configmaps",
               reconcile = reconcile, workers = 4)
mgr$run(leader_election = "site-operator", health_port = 8081L)
```

* `set_owner()` makes the ConfigMap belong to the `Site`. Kubernetes
  deletes it with the `Site`, and a change to it reconciles the `Site`
  again.
* `kube_patch_status()` writes the status subresource, and `kube_event()`
  records an event that `kubectl describe` shows.
* `requeue()` retries with backoff, and `requeue_after(seconds)` looks
  again later. An error is logged and retried.
* `workers` runs that many reconciles at once (needs `mirai`).
* `leader_election` lets only one replica work at a time, and
  `health_port` serves `/healthz` and `/readyz` for the pod's probes.
* For cleanup outside the cluster, use `add_finalizer()`,
  `is_deleting()` and `remove_finalizer()`.

`use_operator("site-operator", name = "site-operator", group =
"example.com", kind = "Site")` writes this as a project, with a CRD,
RBAC, a Dockerfile and a Deployment.
[Writing an operator](https://ian-flores.github.io/rk8s/articles/operators.html)
(`vignette("operators")`) goes from there to replicas running in a
cluster.

### Exec and port-forward

```r
r <- kube_exec(k, "nginx-abc", c("ls", "/"))
cat(r$stdout)
r$exit_code

fwd <- kube_port_forward(k, "nginx-abc", "8080:80")
httr2::req_perform(httr2::request("http://127.0.0.1:8080"))
fwd$close()
```

The command is a vector of arguments, not a shell line: use
`c("sh", "-c", "ls / | wc -l")` for shell syntax. A command that exits
non-zero returns its exit code; one that can't be started raises an
`rk8s_exec_error`.

These run over a WebSocket, which can only send a bearer token. Which
kubeconfig users work:

| User authenticates with | Exec and port-forward |
|---|---|
| `token`, `tokenFile` | yes |
| exec plugin (EKS, GKE, AKS and others) | yes |
| `oidc` auth-provider | yes |
| in-cluster ServiceAccount | yes |
| client certificate (kind, minikube, kubeadm defaults) | no, use `kube_token()` |
| basic auth | no, use `kube_token()` |

A cluster with `proxy-url` or `tls-server-name` isn't supported for
these either. Each unsupported case gives an `rk8s_config_error` before
anything is sent.

With a client-certificate user, mint a ServiceAccount token and use the
session `kube_token()` returns:

```r
# once:
#   kubectl create serviceaccount rk8s-dev
#   kubectl create rolebinding rk8s-dev --clusterrole=edit \
#     --serviceaccount=default:rk8s-dev
kt <- kube_token(k, "rk8s-dev", namespace = "default")
kube_exec(kt, "nginx-abc", c("nginx", "-v"))
```

The token lasts an hour by default (`duration =` changes that, within
what the API server allows) and isn't renewed; call `kube_token()` again
when it expires.

### Errors

Errors from rk8s are conditions with classes you can catch by name. An
HTTP error has a class for its status, such as `rk8s_not_found` (404),
`rk8s_forbidden` (403), `rk8s_conflict` (409) or `rk8s_invalid` (422),
plus `rk8s_http_<code>` and `rk8s_api_error`. Its fields include
`status`, `reason`, `body` and `path`.

```r
pod <- tryCatch(kube_get(k, "pod/web"), rk8s_not_found = function(e) NULL)
# the same thing:
pod <- kube_get(k, "pod/web", missing_ok = TRUE)
```

Other failures have their own classes: `rk8s_connection_error` (the API
server couldn't be reached or timed out), `rk8s_config_error` (a problem
with the kubeconfig), `rk8s_unknown_resource` (a resource name nothing
matches; the message suggests close ones) and `rk8s_exec_error`. All of
them inherit from `rk8s_error`. `?"rk8s-conditions"` lists every class.

Ordinary requests time out after 30 seconds (5 to connect) and are
retried up to 3 times when that's safe: reads on 429, 5xx and dropped
connections, and PUT, DELETE and server-side apply on 429 and dropped
connections. POST is never retried. `kube(timeout =, max_retries =)`
changes the limits, and `options(rk8s.verbose = TRUE)` logs each retry.

### The generated API

When the verbs don't have what you need, use the generated classes
directly. Their method names match the official Python client.

```r
core <- CoreV1Api$new(k$client)
pods <- V1PodList$from_list(core$list_pod_for_all_namespaces())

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

API groups added after Kubernetes 1.31 have no generated classes, but
the verbs reach them through discovery, or with `"group/version:Kind"`.
`DynamicClient` gives the same untyped access as an object
(`k$dynamic$resource("example.com/v1", "Foo")$list()`), and
`parse_quantity(c("100m", "256Mi"))` turns resource quantities into
numbers.

## Authentication

rk8s supports what's commonly found in kubeconfig files: tokens and token
files, client certificates, basic auth, exec plugins (EKS, GKE,
kubelogin and others), the `oidc` auth-provider, `proxy-url`,
`tls-server-name`, `insecure-skip-tls-verify`, and a `KUBECONFIG` that
lists several files. Exec and port-forward support fewer of these; see
the table above. Inside a pod, use the ServiceAccount instead:

```r
k <- kube(client = ApiClient$new(load_incluster_config()))
```

## Troubleshooting

* **`rk8s_unknown_resource` for a custom resource.** Check the CRD is
  installed and `Established` (`kubectl get crd`), and that the name
  appears in `kube_resources(k)`.
* **`rk8s_forbidden` (403).** The user or ServiceAccount lacks RBAC for
  that verb on that resource. The message names both; `kubectl auth
  can-i <verb> <resource>` confirms it.
* **Exec or port-forward fails with a client-certificate error.** Use
  `kube_token()`, as shown above.
* **An operator's reconcile never runs.** Check its log for 403s (add the
  resource to `deploy/rbac.yaml`), and that the replica holds the lease:
  `kubectl get lease <name> -o yaml` shows the holder.
* **A 500 mentioning `expected list` when applying from R.** A field that
  should be an array was given as a length-one vector; wrap it in
  `list()` or `I()`.
* **On Windows, "certificate chain was issued by an authority that is not
  trusted".** R's curl uses Windows' Schannel TLS by default, which ignores
  the cluster CA in your kubeconfig. Add `CURL_SSL_BACKEND=openssl` to your
  `.Renviron` (`usethis::edit_r_environ()`) and restart R, or import the
  cluster CA into the Windows certificate store.
  The same setting fixes "Schannel cannot use" client-certificate errors.
* **A request times out.** The default limit is 30 seconds. Raise it with
  `kube(timeout = 120)` for slow calls, and check the server address with
  `print(k)`.

## Development

The classes in `R/gen_*.R` are generated from the OpenAPI spec pinned in
`tools/gen/spec/`. To target a newer Kubernetes release, replace the
spec and regenerate:

```bash
Rscript tools/gen/generate.R tools/gen/spec/swagger.json R
```

The unit tests run against fake API servers. The integration tests in
`tests/integration/` need a cluster you don't mind writing to (kind
works):

```bash
RK8S_E2E=1 Rscript tests/integration/run.R
```

## License

Apache 2.0
