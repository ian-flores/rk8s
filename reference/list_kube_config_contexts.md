# List contexts in a kubeconfig

List contexts in a kubeconfig

## Usage

``` r
list_kube_config_contexts(config_file = NULL)
```

## Arguments

- config_file:

  Path to a kubeconfig. Defaults to `$KUBECONFIG` (merged as described
  above) or `~/.kube/config`.

## Value

A data frame with one row per context and columns `name`, `cluster`,
`user`, `namespace` (character, `NA` when unset) and `current` (logical,
`TRUE` for the kubeconfig's `current-context`).

## Examples

``` r
sample <- system.file("extdata", "kubeconfig.yaml", package = "rk8s")
ctx <- list_kube_config_contexts(sample)
ctx
#>   name cluster      user namespace current
#> 1  dev     dev  dev-user   default    TRUE
#> 2 prod    prod prod-user       web   FALSE
ctx$name[ctx$current]
#> [1] "dev"
```
