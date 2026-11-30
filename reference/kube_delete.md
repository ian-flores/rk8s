# Delete a resource

Delete a resource

## Usage

``` r
kube_delete(
  k,
  ref,
  name = NULL,
  namespace = k$namespace,
  grace_period = NULL,
  propagation_policy = NULL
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

- grace_period:

  Optional override for the default termination grace, in seconds.

- propagation_policy:

  How dependents are deleted: `"Orphan"`, `"Background"`, or
  `"Foreground"`. `NULL` (the default) uses the server default for the
  resource (`"Background"` for most kinds).

## Value

Invisibly, an `rk8s_object`: the object (still present, with
`metadata$deletionTimestamp` set, when finalizers or foreground deletion
delay removal) or the server's `Status` (`kind = "Status"`) when it was
removed at once.

## Examples

``` r
if (FALSE) { # \dontrun{
k <- kube()
kube_delete(k, "deployment/nginx")
kube_delete(k, "job", "batch-1", propagation_policy = "Foreground")
} # }
```
