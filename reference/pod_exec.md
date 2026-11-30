# Run a command in a pod, capture stdout/stderr/exit code

Higher-level one-shot wrapper over
[`pod_exec_open()`](https://ian-flores.github.io/rk8s/reference/pod_exec_open.md)
for the common case: "run this and tell me what happened". Blocks until
the remote command exits and the connection closes.
[`kube_exec()`](https://ian-flores.github.io/rk8s/reference/kube_exec.md)
is the same call on a `Kube` session, with the namespace defaulting to
the session's.

## Usage

``` r
pod_exec(
  client,
  namespace,
  name,
  command,
  container = NULL,
  stdin_data = NULL,
  timeout = 60
)
```

## Arguments

- client:

  An
  [ApiClient](https://ian-flores.github.io/rk8s/reference/ApiClient.md)
  (typically `kube()$client`) or a `Kube` session from
  [`kube()`](https://ian-flores.github.io/rk8s/reference/Kube.md).

- namespace:

  Namespace of the pod.

- name:

  Pod name.

- command:

  Character vector: the command and its arguments, one element each
  (`c("ls", "-la")`, not `"ls -la"`). No shell is involved; use
  `c("sh", "-c", "...")` for shell syntax.

- container:

  Optional container name (see above for pods with more than one
  container).

- stdin_data:

  Optional character or raw vector to send on stdin before closing the
  input channel.

- timeout:

  Wall-clock cap in seconds (default 60). Sessions that exceed it are
  forcibly closed; `timed_out = TRUE` is set on the result.

## Value

A list with `stdout` (character), `stderr` (character), `exit_code`
(integer, or `NA` if the session timed out or ended without a status),
and `timed_out` (logical).

## Details

A command that runs and exits non-zero is not an error: its exit code is
returned. A command that cannot be started at all (for example, the
executable does not exist in the container) raises an `rk8s_exec_error`
carrying the kubelet's message (`$status` holds the `metav1.Status`).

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
r <- pod_exec(k, "default", "nginx-abc", c("ls", "-la", "/"))
cat(r$stdout); message("exit ", r$exit_code)
} # }
```
