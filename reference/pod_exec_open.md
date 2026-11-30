# Open an interactive exec session on a pod

Checks that the pod exists (one `GET` through the
[ApiClient](https://ian-flores.github.io/rk8s/reference/ApiClient.md),
so a missing pod raises the API server's 404 and missing permissions its
403), then opens a WebSocket to
`/api/v1/namespaces/{ns}/pods/{name}/exec` and returns a
[PodExecSession](https://ian-flores.github.io/rk8s/reference/PodExecSession.md)
you can write to and read from.

## Usage

``` r
pod_exec_open(
  client,
  namespace,
  name,
  command,
  container = NULL,
  stdin = FALSE,
  stdout = TRUE,
  stderr = TRUE,
  tty = FALSE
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

- stdin, stdout, stderr:

  Logical; which streams to enable (default stdout+stderr only).

- tty:

  Logical; allocate a TTY (combines stdout+stderr; supports terminal
  resize events).

## Value

A
[PodExecSession](https://ian-flores.github.io/rk8s/reference/PodExecSession.md).

## Details

The `v5.channel.k8s.io` subprotocol (Kubernetes 1.29+) is offered first,
with `v4.channel.k8s.io` as a fallback; only v5 can signal end of input,
which `close_stdin()` needs.

Requires the `nanonext` package (a Suggests dependency). The API
server's certificate is verified against the kubeconfig CA (or the
system CA bundle) and its hostname is checked, unless the kubeconfig
sets `insecure-skip-tls-verify`. See
[`pod_exec()`](https://ian-flores.github.io/rk8s/reference/pod_exec.md)
for which authentication methods work.

If the pod has several containers and `container` is `NULL`, the
container named by the `kubectl.kubernetes.io/default-container`
annotation is used; without one, an `rk8s_exec_error` lists the
container names.

## Examples

``` r
if (FALSE) { # \dontrun{
k <- kube()
s <- pod_exec_open(k, "default", "nginx-abc", c("/bin/sh"), stdin = TRUE)
s$on_stdout(function(b) cat(rawToChar(b)))
s$write_stdin("ls -la\n")
s$wait(timeout = 2)   # dispatch the output before closing
s$close()
} # }
```
