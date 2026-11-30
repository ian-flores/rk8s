# Scale a workload

Sets `spec.replicas` through the `scale` subresource, which Deployments,
StatefulSets, ReplicaSets, ReplicationControllers and CRDs with a scale
subresource provide.

## Usage

``` r
kube_scale(k, ref, replicas, name = NULL, namespace = k$namespace)
```

## Arguments

- k:

  A [Kube](https://ian-flores.github.io/rk8s/reference/Kube.md) session.

- ref:

  Resource reference; may embed the name (`"deployment/web"`).

- replicas:

  New replica count.

- name:

  Resource name, when not embedded in `ref`.

- namespace:

  Namespace (defaults to `k$namespace`). For a collection, `NULL` lists
  across all namespaces; for a single object, `NULL` uses `k$namespace`.
  Ignored for cluster-scoped resources.

## Value

Invisibly, the updated `Scale` object (class `rk8s_object`).

## Examples

``` r
if (FALSE) { # \dontrun{
k <- kube()
kube_scale(k, "deployment/web", 3)
kube_scale(k, "statefulset", replicas = 0, name = "db")
} # }
```
