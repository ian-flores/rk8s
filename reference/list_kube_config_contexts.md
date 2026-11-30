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
if (FALSE) { # \dontrun{
ctx <- list_kube_config_contexts()
ctx$name[ctx$current]
} # }
```
