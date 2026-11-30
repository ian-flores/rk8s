# Run a command in a pod (session verb)

The `Kube`-session form of
[`pod_exec()`](https://ian-flores.github.io/rk8s/reference/pod_exec.md):
`kube_exec(k, pod, command)` runs `command` in `pod` in the session's
default namespace. See
[`pod_exec()`](https://ian-flores.github.io/rk8s/reference/pod_exec.md)
for the return value, errors and which authentication methods work
(client-certificate users: see
[`kube_token()`](https://ian-flores.github.io/rk8s/reference/kube_token.md)).

## Usage

``` r
kube_exec(k, pod, command, namespace = k$namespace, ...)
```

## Arguments

- k:

  A `Kube` session from
  [`kube()`](https://ian-flores.github.io/rk8s/reference/Kube.md) or
  [`kube_token()`](https://ian-flores.github.io/rk8s/reference/kube_token.md).

- pod:

  Pod name.

- command:

  Character vector: the command and its arguments.

- namespace:

  Namespace of the pod (default: the session's).

- ...:

  Passed to
  [`pod_exec()`](https://ian-flores.github.io/rk8s/reference/pod_exec.md):
  `container`, `stdin_data`, `timeout`.

## Value

A list with `stdout` (character), `stderr` (character), `exit_code`
(integer, or `NA` if the session timed out or ended without a status),
and `timed_out` (logical).

## Authentication

Exec and port-forward use a WebSocket client (`nanonext`) that sends a
bearer token, so not every kubeconfig user works:

- works: `token`, `tokenFile`, exec plugins (EKS, GKE, AKS, ...), OIDC
  `auth-provider`, in-cluster ServiceAccount tokens, and sessions made
  with
  [`kube_token()`](https://ian-flores.github.io/rk8s/reference/kube_token.md);

- does not work: client certificates (the kind / minikube default; use
  [`kube_token()`](https://ian-flores.github.io/rk8s/reference/kube_token.md)),
  basic auth (`username`/`password`), a cluster `proxy-url`, and
  `tls-server-name`. These raise an `rk8s_config_error` before any
  connection is made.

## Examples

``` r
if (FALSE) { # \dontrun{
k <- kube()
r <- kube_exec(k, "nginx-abc", c("nginx", "-v"))
r$stderr
} # }
```
