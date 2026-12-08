# API classes

Each Kubernetes API group and version has a typed client class, such as
[CoreV1Api](https://ian-flores.github.io/rk8s/reference/CoreV1Api.md) or
[AppsV1Api](https://ian-flores.github.io/rk8s/reference/AppsV1Api.md),
generated from the Kubernetes OpenAPI specification. Its methods are
named after the operations of the official Python client:
`CoreV1Api$new()$list_namespaced_pod("default")`.

## Details

Methods take these arguments:

- Path parameters, such as `name` and `namespace`, come first and are
  required.

- `body`, for operations that send an object: a model object (such as a
  [V1Pod](https://ian-flores.github.io/rk8s/reference/V1Pod.md)) or a
  plain list in the API's JSON shape.

- Query parameters, in snake_case (`label_selector` is the
  `labelSelector` parameter of the Kubernetes API reference), default to
  `NULL`, which leaves them out of the request. A query parameter with
  the same name as a path parameter gets a `_query` suffix.

- `content_type`, for patch operations: the patch format, by default
  `"application/strategic-merge-patch+json"`;
  `"application/merge-patch+json"`, `"application/json-patch+json"` and
  `"application/apply-patch+yaml"` (server-side apply) also work.

Methods return model objects, or the parsed response for operations
without a typed response. Errors are classed conditions; see
[rk8s-conditions](https://ian-flores.github.io/rk8s/reference/rk8s-conditions.md).
The verbs
([`kube_get()`](https://ian-flores.github.io/rk8s/reference/kube_get.md)
and friends) cover most everyday work with less ceremony.

## Examples

``` r
sample <- system.file("extdata", "kubeconfig.yaml", package = "rk8s")
api <- CoreV1Api$new(ApiClient$new(load_kube_config(sample)))
if (FALSE) { # \dontrun{
# Needs a cluster to talk to:
pods <- api$list_namespaced_pod("default", label_selector = "app=web")
} # }
```
