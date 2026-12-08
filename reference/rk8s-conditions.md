# Conditions raised by rk8s

Every error rk8s raises is a classed condition that inherits from
`rk8s_error`, so it can be caught selectively with
[`tryCatch()`](https://rdrr.io/r/base/conditions.html) or
[`withCallingHandlers()`](https://rdrr.io/r/base/conditions.html) by
class instead of by matching message text:

## Details


    pod <- tryCatch(kube_get(k, "pod/web"), rk8s_not_found = function(e) NULL)
    tryCatch(kube_apply(k, obj), rk8s_conflict = function(e) retry())

## HTTP errors

Any non-2xx response from the API server (typed methods such as
[CoreV1Api](https://ian-flores.github.io/rk8s/reference/CoreV1Api.md),
the
[DynamicClient](https://ian-flores.github.io/rk8s/reference/DynamicClient.md),
`kube_*` verbs, and watches) raises a condition with class
`c("rk8s_http_<code>", <specific>, "rk8s_api_error", "rk8s_error", "error", "condition")`,
where `<code>` is the status (e.g. `rk8s_http_404`) and `<specific>` is
one of:

- `rk8s_unauthorized`:

  401

- `rk8s_forbidden`:

  403

- `rk8s_not_found`:

  404

- `rk8s_conflict`:

  409 (e.g. `AlreadyExists`, stale `resourceVersion`, server-side apply
  field conflicts)

- `rk8s_gone`:

  410 (expired `resourceVersion` / continue token)

- `rk8s_invalid`:

  422 (validation failed)

- `rk8s_too_many_requests`:

  429

- `rk8s_server_error`:

  any 5xx

Other 4xx statuses (400, 405, 406, 415, ...) carry only
`rk8s_http_<code>` and `rk8s_api_error`.

Fields of an HTTP error condition `e`:

- `e$status`:

  Integer HTTP status.

- `e$reason`:

  The Kubernetes `Status` reason (e.g. `"NotFound"`, `"AlreadyExists"`)
  when the server sent one, otherwise the HTTP reason phrase.

- `e$message`:

  Human-readable message, including the server's own message.

- `e$body`:

  The parsed response body (usually a `metav1.Status` as a list), or the
  raw text if it was not JSON.

- `e$path`:

  Request path, e.g. `"/api/v1/namespaces/default/pods/web"`.

- `e$method`:

  HTTP method.

- `e$exception`:

  The
  [ApiException](https://ian-flores.github.io/rk8s/reference/ApiException.md)
  (kept for compatibility).

A 404 from an API discovery endpoint (`/apis/<group>/<version>`) means
the group/version is not served; its message says so and hints that a
CRD may not be installed or not yet `Established`.

## Other errors

- `rk8s_connection_error`:

  The API server could not be reached (connection refused, DNS failure,
  TLS failure, timeout). Fields: `host` and `curl_message` (the
  underlying libcurl message). Connection failures are retried only for
  idempotent requests; a timeout is never retried.

- `rk8s_config_error`:

  The kubeconfig or in-cluster configuration is unusable: missing file,
  malformed YAML, unknown context (the message lists the available
  ones), missing cluster/user entry, OIDC auth-provider problems, or a
  `Configuration` without `host`. Field: `file` where known.

- `rk8s_exec_error`:

  An `exec` credential plugin was not found, failed, or printed an
  invalid `ExecCredential`; or a command run with
  [`kube_exec()`](https://ian-flores.github.io/rk8s/reference/kube_exec.md)
  /
  [`pod_exec()`](https://ian-flores.github.io/rk8s/reference/pod_exec.md)
  could not start (for example the executable does not exist), the pod
  is not running, or the pod has several containers and none was chosen.
  Fields for exec: `status`, `stdout`, `stderr`.

- `rk8s_unknown_resource`:

  A resource reference (e.g. a typo in `kube_get(k, "deploymnet")`) did
  not match anything the cluster serves. Fields: `ref`, `suggestions`
  (near matches).

All of these also inherit `rk8s_error`. Errors from invalid R arguments
(wrong type, missing required argument) are ordinary `simpleError`s.

## Retries and timeouts

Ordinary (non-streaming) requests time out after `Configuration$timeout`
seconds (default 30; connecting is capped at `connect_timeout`, default
5). They are retried up to `max_retries` times with jittered exponential
backoff: GET/HEAD on 429, 500/502/503/504 and connection failures; PUT,
DELETE and server-side apply PATCH on 429 and connection failures; POST
and other PATCH requests never (a retry could create a duplicate). Set
`options(rk8s.verbose = TRUE)` to log each retry.

## Examples

``` r
# Catch one kind of error by its class:
tryCatch(
  load_kube_config("no-such-kubeconfig"),
  rk8s_config_error = function(e) message("config: ", conditionMessage(e))
)
#> config: kubeconfig file 'no-such-kubeconfig' does not exist.

# Every rk8s error also has class rk8s_error:
e <- tryCatch(load_kube_config("no-such-kubeconfig"), rk8s_error = function(e) e)
class(e)
#> [1] "rk8s_config_error" "rk8s_error"        "error"            
#> [4] "condition"        

if (FALSE) { # \dontrun{
# Needs a cluster to talk to:
k <- kube()
pod <- tryCatch(kube_get(k, "pod/web"), rk8s_not_found = function(e) NULL)

tryCatch(kube_get(k, "pods"), rk8s_error = function(e) {
  message("rk8s failed: ", conditionMessage(e))
})

# Inspect an HTTP error
e <- tryCatch(kube_get(k, "pod/nope"), rk8s_api_error = function(e) e)
e$status; e$reason; e$path
} # }
```
