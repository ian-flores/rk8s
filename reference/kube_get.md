# Get one or many Kubernetes resources

If `name` is given (or embedded in `ref` as `"kind/name"`), returns a
single object. Otherwise lists the collection, fetching every page
(`limit`/`continue`) so large collections come back whole;
[`kube_list()`](https://ian-flores.github.io/rk8s/reference/kube_list.md)
pages the same way.

## Usage

``` r
kube_get(
  k,
  ref,
  name = NULL,
  namespace = k$namespace,
  label_selector = NULL,
  field_selector = NULL,
  ...,
  missing_ok = FALSE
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

- name:

  Optional resource name (overrides any name in `ref`).

- namespace:

  Namespace (defaults to `k$namespace`). For a collection, `NULL` lists
  across all namespaces; for a single object, `NULL` uses `k$namespace`.
  Ignored for cluster-scoped resources.

- label_selector, field_selector:

  Optional selectors for list calls: a string (`"app=web,tier!=db"`), a
  named character vector, or a named list (`list(app = "web")`, sent as
  `app=web`).

- ...:

  Extra query parameters passed through to the API.

- missing_ok:

  If `TRUE`, fetching a single object that does not exist returns `NULL`
  instead of raising a not-found error.

## Value

One object (class `rk8s_object`) when fetching by name; otherwise the
`*List` envelope (class `rk8s_list`) whose `items` each carry
`apiVersion` and `kind`. Use
[`as.data.frame()`](https://rdrr.io/r/base/as.data.frame.html) on a list
for a table (namespace, name, kind, age, status); for a tibble, call
`tibble::as_tibble(as.data.frame(x))`.

## Examples

``` r
if (FALSE) { # \dontrun{
k <- kube()
kube_get(k, "pods", namespace = "default")
kube_get(k, "pods", namespace = NULL)          # all namespaces
kube_get(k, "pods", label_selector = list(app = "web"))
kube_get(k, "pod", "nginx-abc", namespace = "default")
kube_get(k, "deployment/nginx", namespace = "default")
kube_get(k, "apps/v1:Deployment/nginx", namespace = "default")
kube_get(k, "configmap/maybe", missing_ok = TRUE)   # NULL if absent
} # }
```
