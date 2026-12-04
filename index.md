# rk8s

[![R-CMD-check](https://github.com/ian-flores/rk8s/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/ian-flores/rk8s/actions/workflows/R-CMD-check.yaml)

A Kubernetes client for R. It reads your kubeconfig the way kubectl
does, so if `kubectl get pods` works, so does this:

``` r

library(rk8s)
k <- kube()
kube_get(k, "pods")
```

## Installation

rk8s isn’t on CRAN yet:

``` r

remotes::install_github("ian-flores/rk8s")
```

Exec and port-forward need `nanonext` (port-forward also `callr`),
leader election needs `callr`, and parallel reconciles need `mirai`.

## A quick tour

``` r

kube_apply(k, "deployment.yaml")          # server-side apply: file, YAML or R list
kube_scale(k, "deployment/nginx", 5)
kube_logs(k, "deployment/nginx", tail = 50)
as.data.frame(kube_get(k, "pods"))

kube_exec(k, "nginx-abc", c("ls", "/"))$stdout
fwd <- kube_port_forward(k, "nginx-abc", "8080:80")

kube_watch(k, "pods", on_event = function(type, obj) {
  message(type, " ", obj$metadata$name)
  TRUE
})
```

Resources are named the way kubectl names them (`"pods"`, `"deploy"`,
`"deployment/nginx"`), custom resources included. Errors are classed
conditions such as `rk8s_not_found` that you can catch by name.

For controllers, a `Manager` runs your reconcile function for each
object that changes, with leader election, health probes and parallel
workers.
[`use_operator()`](https://ian-flores.github.io/rk8s/reference/use_operator.md)
scaffolds a project ready to deploy:

``` r

mgr <- Manager$new(k)
mgr$controller("example.com/v1:Site", owns = "configmaps",
               reconcile = function(req, k) NULL)
mgr$run(leader_election = "site-operator", health_port = 8081L)
```

Behind the verbs is a client generated from the Kubernetes 1.37 OpenAPI
spec (`CoreV1Api`, `V1Pod` and the rest) for anything they don’t cover.

rk8s supports the Kubernetes releases upstream still maintains (1.35 to
1.37 today).

## Learn more

- [Getting
  started](https://ian-flores.github.io/rk8s/articles/getting-started.html):
  connecting and authentication, the verbs, informers, exec and
  port-forward, leader election, errors and troubleshooting.
- [Writing an
  operator](https://ian-flores.github.io/rk8s/articles/operators.html):
  from
  [`use_operator()`](https://ian-flores.github.io/rk8s/reference/use_operator.md)
  to replicas running in a cluster.
- [Reference](https://ian-flores.github.io/rk8s/reference/): every
  function and class.

On Windows, if a cluster’s certificate is “issued by an authority that
is not trusted”, add `CURL_SSL_BACKEND=openssl` to your `.Renviron`; see
the getting-started guide’s troubleshooting section.

Contributions are welcome; see
[CONTRIBUTING.md](https://ian-flores.github.io/rk8s/CONTRIBUTING.md).

## License

Apache 2.0
