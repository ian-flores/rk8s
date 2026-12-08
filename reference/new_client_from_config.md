# Shorthand for loading config + constructing an [ApiClient](https://ian-flores.github.io/rk8s/reference/ApiClient.md).

Shorthand for loading config + constructing an
[ApiClient](https://ian-flores.github.io/rk8s/reference/ApiClient.md).

## Usage

``` r
new_client_from_config(config_file = NULL, context = NULL)
```

## Arguments

- config_file:

  Path to a kubeconfig. Defaults to `$KUBECONFIG` (merged as described
  above) or `~/.kube/config`.

- context:

  Context name. Defaults to the kubeconfig's `current-context`.

## Value

An
[ApiClient](https://ian-flores.github.io/rk8s/reference/ApiClient.md).

## Examples

``` r
sample <- system.file("extdata", "kubeconfig.yaml", package = "rk8s")
client <- new_client_from_config(sample)
core <- CoreV1Api$new(client)
if (FALSE) { # \dontrun{
# Needs a cluster to talk to:
core$list_namespace()
} # }
```
