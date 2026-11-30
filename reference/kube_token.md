# A session that authenticates with a ServiceAccount token

Mints a short-lived token for a ServiceAccount with the `TokenRequest`
API (`POST .../serviceaccounts/{name}/token`, the same call as
`kubectl create token`) and returns a new `Kube` session for the same
cluster (same server, CA and TLS settings) that sends that token instead
of the original credentials.

## Usage

``` r
kube_token(k, service_account, namespace = k$namespace, duration = 3600)
```

## Arguments

- k:

  A `Kube` session from
  [`kube()`](https://ian-flores.github.io/rk8s/reference/Kube.md) whose
  credentials may create tokens for the ServiceAccount (`create` on
  `serviceaccounts/token`).

- service_account:

  ServiceAccount name.

- namespace:

  Namespace of the ServiceAccount (default: the session's namespace).

- duration:

  Requested token lifetime in seconds (default 3600; the API server's
  minimum is 600).

## Value

A new `Kube` session with the same default namespace and field manager
as `k`.

## Details

The main use is exec and port-forward from a client-certificate
kubeconfig (the default for kind and minikube): the WebSocket transport
can only send a bearer token, so `kube_exec(kube(), ...)` fails there,
while `kube_exec(kube_token(kube(), "my-sa"), ...)` works. The token
carries the ServiceAccount's permissions, so it needs RBAC for what you
do with it (for example `create` on `pods/exec` or `pods/portforward`).

The token is not renewed: once it expires (after `duration` seconds, or
earlier if the API server caps token lifetimes) call `kube_token()`
again.

## Examples

``` r
if (FALSE) { # \dontrun{
k <- kube()                      # e.g. kind: client-certificate auth
# once: kubectl create serviceaccount debugger
#       kubectl create rolebinding debugger --clusterrole=edit \
#         --serviceaccount=default:debugger
kt <- kube_token(k, "debugger", namespace = "default")
kube_exec(kt, "nginx-abc", c("nginx", "-v"))
} # }
```
