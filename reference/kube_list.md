# List a resource (always; never returns a single object)

Convenience wrapper over
[`kube_get()`](https://ian-flores.github.io/rk8s/reference/kube_get.md)
that ignores any embedded name in `ref`. Like
[`kube_get()`](https://ian-flores.github.io/rk8s/reference/kube_get.md),
it fetches every page of the collection.

## Usage

``` r
kube_list(
  k,
  ref,
  namespace = k$namespace,
  label_selector = NULL,
  field_selector = NULL,
  ...
)
```

## Arguments

- k:

  A [Kube](https://ian-flores.github.io/rk8s/reference/Kube.md) session.

- ref:

  Resource reference: a resource name (`"pods"`, `"po"`,
  `"deployments.apps"`, a CRD plural), `"kind/name"`, or explicit
  `"apiVersion:Kind"` / `"apiVersion:Kind/name"` /
  `c(apiVersion, Kind)`. See
  [`kube()`](https://ian-flores.github.io/rk8s/reference/Kube.md).

- namespace:

  Namespace (defaults to `k$namespace`); `NULL` lists across all
  namespaces.

- label_selector, field_selector:

  Optional selectors for list calls: a string (`"app=web,tier!=db"`), a
  named character vector, or a named list (`list(app = "web")`, sent as
  `app=web`).

- ...:

  Extra query parameters passed through to the API.

## Value

The `*List` envelope (class `rk8s_list`); each item carries `apiVersion`
and `kind`.

## Examples

``` r
if (FALSE) { # \dontrun{
k <- kube()
kube_list(k, "deployments")
as.data.frame(kube_list(k, "pods", namespace = NULL))
} # }
```
