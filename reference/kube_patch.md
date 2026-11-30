# Patch a resource

Patch a resource

## Usage

``` r
kube_patch(
  k,
  ref,
  name = NULL,
  patch,
  type = c("merge", "strategic", "json"),
  namespace = k$namespace
)
```

## Arguments

- k:

  A [Kube](https://ian-flores.github.io/rk8s/reference/Kube.md) session.

- ref:

  Resource reference; may embed the name (`"deployment/web"`).

- name:

  Optional resource name (overrides any name in `ref`).

- patch:

  The patch: an R list (serialized to JSON) or a JSON string. For
  `type = "json"`, a list of operations such as
  `list(list(op = "replace", path = "/spec/replicas", value = 2))`; a
  single operation may be given on its own.

- type:

  `"merge"` (JSON merge patch, RFC 7386; the default), `"strategic"`
  (strategic merge patch; built-in kinds only), or `"json"` (JSON patch,
  RFC 6902).

- namespace:

  Namespace (defaults to `k$namespace`).

## Value

Invisibly, the patched object (class `rk8s_object`).

## Examples

``` r
if (FALSE) { # \dontrun{
k <- kube()
kube_patch(k, "deployment/web", patch = list(spec = list(replicas = 2)))
kube_patch(k, "deployment/web", type = "json",
           patch = list(op = "replace", path = "/spec/replicas", value = 3))
} # }
```
