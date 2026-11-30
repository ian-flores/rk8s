# Forward a pod port to a local port (session verb)

The `Kube`-session form of
[`pod_port_forward()`](https://ian-flores.github.io/rk8s/reference/pod_port_forward.md),
with the namespace defaulting to the session's. `ports` takes one
mapping, either a remote port (`80`, bound to a random local port) or a
kubectl-style `"LOCAL:REMOTE"` string (`"8080:80"`). Call it again for
more ports.

## Usage

``` r
kube_port_forward(k, pod, ports, namespace = k$namespace, ...)
```

## Arguments

- k:

  A `Kube` session from
  [`kube()`](https://ian-flores.github.io/rk8s/reference/Kube.md) or
  [`kube_token()`](https://ian-flores.github.io/rk8s/reference/kube_token.md).

- pod:

  Pod name.

- ports:

  A remote port number, or a `"LOCAL:REMOTE"` string.

- namespace:

  Namespace of the pod (default: the session's).

- ...:

  Passed to
  [`pod_port_forward()`](https://ian-flores.github.io/rk8s/reference/pod_port_forward.md)
  (e.g. `local_port`).

## Value

A `PortForwardBridge` with fields `port` (the local port),
`remote_port`, `process` (the `callr` background handle) and `log_path`,
and methods `$log(n = 20)` (last lines of the child's log) and
`$close()` (stops the child; returns invisibly).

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
fwd <- kube_port_forward(k, "nginx-abc", "8080:80")
readLines(url("http://127.0.0.1:8080/"))
fwd$close()
} # }
```
