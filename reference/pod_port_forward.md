# Forward a pod port to a local TCP listener (kubectl-style)

Stands up a local TCP listener on the loopback interface (`127.0.0.1`
only, like kubectl; other hosts cannot connect) in a `callr` child
process and bridges every accepted connection to a port on a pod. Each
local connection gets its own port-forward WebSocket, so one failed
upstream connection (pod restarting, remote port closed, token rejected)
only drops that local connection: the failure is written to the bridge's
log (`$log()`) and the bridge keeps accepting. Connections are served at
the same time (a browser's parallel requests work), and each stays open,
however long it is idle, until the local client closes it or the pod
side fails. The listener is a small piece of C code in rk8s, since R
itself can only listen on every interface. Returns once the listener is
up; the bridge lives until you call `$close()` (or the bridge object is
garbage collected, or R exits).
[`kube_port_forward()`](https://ian-flores.github.io/rk8s/reference/kube_port_forward.md)
is the same call on a `Kube` session.

## Usage

``` r
pod_port_forward(client, namespace, name, remote_port, local_port = 0)
```

## Arguments

- client:

  An
  [ApiClient](https://ian-flores.github.io/rk8s/reference/ApiClient.md)
  or a `Kube` session from
  [`kube()`](https://ian-flores.github.io/rk8s/reference/Kube.md).

- namespace, name:

  Pod coordinates.

- remote_port:

  Pod-side port to connect to.

- local_port:

  Local port to bind. `0` (default) picks a random ephemeral port; the
  chosen port is exposed as `$port` on the result.

## Value

A `PortForwardBridge` with fields `port` (the local port),
`remote_port`, `process` (the `callr` background handle) and `log_path`,
and methods `$log(n = 20)` (last lines of the child's log) and
`$close()` (stops the child; returns invisibly).

## Details

Before starting the child, the pod is fetched (a missing pod raises the
API server's 404, a forbidden one its 403) and, when the cluster allows
it, a `SelfSubjectAccessReview` checks that you may `create`
`pods/portforward`.

## Credentials in the child process

The child receives a snapshot of the current bearer token. If the
kubeconfig user gets its token from an exec plugin, a token file or an
OIDC auth-provider, the child re-evaluates it for every new local
connection (falling back to the snapshot if that fails), so long-lived
bridges survive token rotation. A static token, or a session from
[`kube_token()`](https://ian-flores.github.io/rk8s/reference/kube_token.md),
is used as is and stops working when it expires.

## Examples

``` r
if (FALSE) { # \dontrun{
k <- kube()
fwd <- pod_port_forward(k, "default", "nginx-abc", remote_port = 80)
httr2::request(paste0("http://127.0.0.1:", fwd$port)) |> httr2::req_perform()
fwd$log()
fwd$close()
} # }
```
