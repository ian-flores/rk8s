# Open a port-forward session to a pod

Checks that the pod exists and is running (one `GET` through the
[ApiClient](https://ian-flores.github.io/rk8s/reference/ApiClient.md),
so a missing pod raises the API server's 404), then opens a WebSocket to
`/api/v1/namespaces/{ns}/pods/{name}/portforward` and returns a
[PodPortForwardSession](https://ian-flores.github.io/rk8s/reference/PodPortForwardSession.md).
Unlike `kubectl port-forward`, this does **not** stand up a local TCP
listener (see
[`pod_port_forward()`](https://ian-flores.github.io/rk8s/reference/pod_port_forward.md)
for that); instead it exposes a programmatic `write(port, bytes)` /
`on_data(port, fn)` API, the direct mapping of the WebSocket protocol.

## Usage

``` r
pod_port_forward_open(client, namespace, name, ports)
```

## Arguments

- client:

  An
  [ApiClient](https://ian-flores.github.io/rk8s/reference/ApiClient.md)
  or a `Kube` session from
  [`kube()`](https://ian-flores.github.io/rk8s/reference/Kube.md).

- namespace, name:

  Pod coordinates.

- ports:

  Integer vector of remote ports to forward (e.g. `c(80, 443)`).

## Value

A
[PodPortForwardSession](https://ian-flores.github.io/rk8s/reference/PodPortForwardSession.md).

## Details

Requires the `nanonext` package. TLS verification works as described for
[`pod_exec_open()`](https://ian-flores.github.io/rk8s/reference/pod_exec_open.md);
see
[`pod_exec()`](https://ian-flores.github.io/rk8s/reference/pod_exec.md)
for which authentication methods work.

## Examples

``` r
if (FALSE) { # \dontrun{
k <- kube()
pf <- pod_port_forward_open(k, "default", "nginx-abc", ports = 80)
pf$on_data(80, function(b) cat(rawToChar(b)))
pf$on_error(function(port, msg) message("port ", port, ": ", msg))
pf$write(80, charToRaw("GET / HTTP/1.1\r\nHost: x\r\nConnection: close\r\n\r\n"))
pf$wait(timeout = 5)
pf$close()
} # }
```
