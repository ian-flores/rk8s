# Create a resource

POSTs each document of a manifest to its collection. Fails with a 409
(`AlreadyExists`) error when the object exists; use
[`kube_apply()`](https://ian-flores.github.io/rk8s/reference/kube_apply.md)
to create-or-update. A copy of an object read with
[`kube_get()`](https://ian-flores.github.io/rk8s/reference/kube_get.md)
can be created: its `metadata$managedFields`, `resourceVersion` and
`uid` are dropped.

## Usage

``` r
kube_create(k, manifest, namespace = k$namespace)
```

## Arguments

- k:

  A [Kube](https://ian-flores.github.io/rk8s/reference/Kube.md) session.

- manifest:

  Path, string, list, or model object.

- namespace:

  Default namespace for documents that don't specify one.

## Value

Invisibly, the created object (class `rk8s_object`), or a list of them
when the manifest has several documents.

## Examples

``` r
if (FALSE) { # \dontrun{
k <- kube()
kube_create(k, list(
  apiVersion = "v1", kind = "ConfigMap",
  metadata = list(name = "demo"), data = list(a = "1")
))
} # }
```
