# Create an informer for a resource

Builds an
[Informer](https://ian-flores.github.io/rk8s/reference/Informer.md) from
a resource reference, resolved through discovery the same way as
[`kube_get()`](https://ian-flores.github.io/rk8s/reference/kube_get.md),
instead of a raw path.

## Usage

``` r
kube_informer(k, ref, namespace = NULL, label_selector = NULL, ...)
```

## Arguments

- k:

  A [Kube](https://ian-flores.github.io/rk8s/reference/Kube.md) session.

- ref:

  Resource reference, e.g. `"pods"`, `"apps/v1:Deployment"` or
  `"example.com/v1:Site"`.

- namespace:

  Namespace to watch. `NULL` (the default) watches all namespaces; it is
  ignored for cluster-scoped resources.

- label_selector:

  Optional label selector: a string (`"app=web"`), a named character
  vector or a named list (`list(app = "web")`).

- ...:

  Passed to `Informer$new()` (`object_from_list`, `page_size`,
  `on_error`).

## Value

An [Informer](https://ian-flores.github.io/rk8s/reference/Informer.md)
(not started).

## Examples

``` r
if (FALSE) { # \dontrun{
k <- kube()
inf <- kube_informer(k, "pods", namespace = "default")
inf$add_event_handler(on_add = function(obj) message("add ", obj$metadata$name))
inf$run(stop_seconds = 10)
} # }
```
