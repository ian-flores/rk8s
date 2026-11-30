# List the resources the cluster serves

Like `kubectl api-resources`: one row per resource at its group's
preferred version, from API discovery. Any `name`, entry of
`short_names`, or `kind` can be used as a resource reference in the
`kube_*` verbs.

## Usage

``` r
kube_resources(k, refresh = FALSE)
```

## Arguments

- k:

  A [Kube](https://ian-flores.github.io/rk8s/reference/Kube.md) session.

- refresh:

  If `TRUE`, re-run discovery (e.g. after installing a CRD).

## Value

A data frame with columns `name`, `short_names` (comma-separated),
`kind`, `group` (`""` for the core group), `version`, `namespaced`
(logical), and `verbs` (comma-separated).

## Examples

``` r
if (FALSE) { # \dontrun{
k <- kube()
r <- kube_resources(k)
r[r$group == "apps", ]
} # }
```
