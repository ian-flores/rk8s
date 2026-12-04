# Kubernetes versions of the cluster and of rk8s

Asks the API server for its version (`GET /version`, what
`kubectl version` shows as "Server Version") and reports it next to the
Kubernetes release rk8s's generated classes come from.

## Usage

``` r
kube_version(k)
```

## Arguments

- k:

  A `Kube` session from
  [`kube()`](https://ian-flores.github.io/rk8s/reference/Kube.md).

## Value

An `rk8s_version` list with `server` (the server's `gitVersion`, such as
`"v1.37.0"` or `"v1.33.5-eks-1234"`), `server_release` (the release as a
[`numeric_version()`](https://rdrr.io/r/base/numeric_version.html),
`1.37`, or `NULL` if it can't be read), `generated` (the release of the
generated classes, such as `"1.31"`) and `platform`.

## Details

The two don't need to match. The verbs
([`kube_get()`](https://ian-flores.github.io/rk8s/reference/kube_get.md),
[`kube_apply()`](https://ian-flores.github.io/rk8s/reference/kube_apply.md)
and the rest) and
[DynamicClient](https://ian-flores.github.io/rk8s/reference/DynamicClient.md)
find resources through the cluster's discovery API, so they reach
everything the cluster serves, including API groups added after the
release rk8s was generated from. The generated classes (`CoreV1Api`,
`V1Pod` and so on) only know the fields of that release; fields a newer
cluster adds are kept when an object is read with `$from_list()` and
written back with `$to_list()`, but they aren't named members of the
class.

## Examples

``` r
if (FALSE) { # \dontrun{
k <- kube()
kube_version(k)
kube_version(k)$server_release >= "1.33"
} # }
```
