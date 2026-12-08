# Load configuration from a kubeconfig file

Mirrors `kubernetes.config.load_kube_config()` from the Python client.
Reads the kubeconfig YAML, selects a context, and returns a populated
[Configuration](https://ian-flores.github.io/rk8s/reference/Configuration.md).

## Usage

``` r
load_kube_config(config_file = NULL, context = NULL, persist_config = FALSE)
```

## Arguments

- config_file:

  Path to a kubeconfig. Defaults to `$KUBECONFIG` (merged as described
  above) or `~/.kube/config`.

- context:

  Context name. Defaults to the kubeconfig's `current-context`.

- persist_config:

  If `TRUE`, write refreshed OIDC tokens back to the kubeconfig file
  that defined the user (like the Python client). The default `FALSE`
  never modifies kubeconfig files.

## Value

A
[Configuration](https://ian-flores.github.io/rk8s/reference/Configuration.md).
Problems with the kubeconfig (missing file, malformed YAML, unknown
context, missing cluster or user entry) raise an `rk8s_config_error`
condition; see
[rk8s-conditions](https://ian-flores.github.io/rk8s/reference/rk8s-conditions.md).

## Details

Like `kubectl`, a `$KUBECONFIG` holding several paths (separated by `:`,
or `;` on Windows) is merged: for clusters, users and contexts the first
file that defines a name wins, `current-context` comes from the first
file that sets it, and relative paths resolve against the file they
appear in. Missing files in the list are ignored.

Supported authentication: bearer `token` / `tokenFile`, client
certificates (file or inline data), basic auth, `exec` credential
plugins (including `provideClusterInfo`), and the `oidc` `auth-provider`
(the id-token is refreshed with the refresh-token when it expires). The
cluster's `proxy-url`, `tls-server-name` and `insecure-skip-tls-verify`
and the context's `namespace` are honoured.

## Examples

``` r
# A sample kubeconfig shipped with the package. With no file given,
# load_kube_config() reads $KUBECONFIG or ~/.kube/config.
sample <- system.file("extdata", "kubeconfig.yaml", package = "rk8s")
cfg <- load_kube_config(sample)
cfg
#> <Configuration>
#>   host:            https://127.0.0.1:6443
#>   context:         dev
#>   namespace:       default
#>   auth:            bearer token <redacted>
#>   verify_ssl:      TRUE
#>   ssl_ca_cert:     -
#>   tls_server_name: -
#>   proxy:           -
#>   timeout:         30 (connect 5)
#>   max_retries:     3
#>   user_agent:      rk8s/0.3.0
cfg <- load_kube_config(sample, context = "prod")   # pick a context
client <- ApiClient$new(cfg)
```
