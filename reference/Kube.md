# Open a Kubernetes session

Returns a `Kube` object: a thin wrapper over
[ApiClient](https://ian-flores.github.io/rk8s/reference/ApiClient.md)
and
[DynamicClient](https://ian-flores.github.io/rk8s/reference/DynamicClient.md)
for working with the cluster through plain R lists instead of the typed
`V1*` model classes:

## Usage

``` r
kube(
  config_file = NULL,
  context = NULL,
  namespace = NULL,
  client = NULL,
  field_manager = "rk8s",
  timeout = NULL,
  max_retries = NULL
)
```

## Arguments

- config_file:

  Passed to
  [`load_kube_config()`](https://ian-flores.github.io/rk8s/reference/load_kube_config.md).

- context:

  Passed to
  [`load_kube_config()`](https://ian-flores.github.io/rk8s/reference/load_kube_config.md).

- namespace:

  Default namespace for verbs that take one. `NULL` (default) uses the
  kubeconfig context's namespace, falling back to `"default"`.

- client:

  Optional pre-built
  [ApiClient](https://ian-flores.github.io/rk8s/reference/ApiClient.md).
  When given, `config_file` and `context` are ignored.

- field_manager:

  Field manager used by
  [`kube_apply()`](https://ian-flores.github.io/rk8s/reference/kube_apply.md)
  (defaults to `"rk8s"`).

- timeout:

  Total time limit in seconds for each ordinary (non-streaming) request,
  or `Inf` for none. `NULL` keeps the
  [Configuration](https://ian-flores.github.io/rk8s/reference/Configuration.md)
  value (default 30). Watches, followed logs, exec and port-forward are
  not affected.

- max_retries:

  Retries for transient failures (see
  [rk8s-conditions](https://ian-flores.github.io/rk8s/reference/rk8s-conditions.md)).
  `NULL` keeps the
  [Configuration](https://ian-flores.github.io/rk8s/reference/Configuration.md)
  value (default 3).

## Value

A `Kube` object. Printing it shows the context, server, namespace and
user.

## Details


    k <- kube()                                   # ~/.kube/config
    kube_get(k, "pods", namespace = "default")
    kube_apply(k, "deployment.yaml")
    kube_logs(k, "deployment/nginx", namespace = "default")
    kube_delete(k, "deployment/nginx", namespace = "default")
    kube_scale(k, "deployment/nginx", 5, namespace = "default")
    kube_watch(k, "pods", on_event = function(type, obj)
                 message(type, " ", obj$metadata$name))

The typed classes (`V1Pod`, `CoreV1Api`, ...) and the
[DynamicClient](https://ian-flores.github.io/rk8s/reference/DynamicClient.md)
remain available; `Kube` is built on both.

A resource reference (`ref`) can be:

- a resource name as `kubectl` accepts it: plural (`"pods"`), singular
  (`"pod"`), short name (`"po"`, `"deploy"`), or kind (`"Deployment"`),
  optionally qualified by group (`"deployments.apps"`). Names not in the
  built-in table, including custom resources, are resolved through API
  discovery; see
  [`kube_resources()`](https://ian-flores.github.io/rk8s/reference/kube_resources.md).

- any of those followed by `/name`: `"deployment/nginx"`

- `"apiVersion:Kind"`, optionally with `/name`: `"apps/v1:Deployment"`,
  `"apps/v1:Deployment/nginx"`

- a `c(apiVersion, Kind)` vector: `c("apps/v1", "Deployment")`

An unknown name raises an `rk8s_unknown_resource` error listing close
matches.

Namespaces: verbs default to the session namespace (`k$namespace`).
`namespace = NULL` means all namespaces for
[`kube_get()`](https://ian-flores.github.io/rk8s/reference/kube_get.md)
/
[`kube_list()`](https://ian-flores.github.io/rk8s/reference/kube_list.md)
collections and
[`kube_watch()`](https://ian-flores.github.io/rk8s/reference/kube_watch.md);
single-object calls use `k$namespace`.

Constructed via `kube()`. Carries an
[ApiClient](https://ian-flores.github.io/rk8s/reference/ApiClient.md), a
[DynamicClient](https://ian-flores.github.io/rk8s/reference/DynamicClient.md),
a default namespace, and a table of built-in resource names.

Usually you don't call `Kube` methods directly; use the `kube_*` verbs
which dispatch into here.

## Public fields

- `client`:

  The backing
  [ApiClient](https://ian-flores.github.io/rk8s/reference/ApiClient.md).

- `dynamic`:

  The backing
  [DynamicClient](https://ian-flores.github.io/rk8s/reference/DynamicClient.md).

- `namespace`:

  Default namespace.

- `field_manager`:

  Field manager used by
  [`kube_apply()`](https://ian-flores.github.io/rk8s/reference/kube_apply.md).

- `user`:

  Kubeconfig user name of the context, when known.

## Methods

### Public methods

- [`Kube$new()`](#method-Kube-new)

- [`Kube$resource()`](#method-Kube-resource)

- [`Kube$resource_and_name()`](#method-Kube-resource_and_name)

- [`Kube$format()`](#method-Kube-format)

- [`Kube$print()`](#method-Kube-print)

- [`Kube$clone()`](#method-Kube-clone)

------------------------------------------------------------------------

### Method `new()`

#### Usage

    Kube$new(client, namespace = "default", field_manager = "rk8s")

#### Arguments

- `client`:

  An
  [ApiClient](https://ian-flores.github.io/rk8s/reference/ApiClient.md).

- `namespace`:

  Default namespace.

- `field_manager`:

  Field manager.

------------------------------------------------------------------------

### Method `resource()`

Resolve a resource reference to a `DynamicResource` whose single-object
calls default to the session namespace.

#### Usage

    Kube$resource(ref)

#### Arguments

- `ref`:

  Resource reference (see `kube()`).

------------------------------------------------------------------------

### Method `resource_and_name()`

Parse a resource reference and return both the resource and a name (if
one was embedded as `"kind/name"`).

#### Usage

    Kube$resource_and_name(ref)

#### Arguments

- `ref`:

  Resource reference (see `kube()`).

------------------------------------------------------------------------

### Method [`format()`](https://rdrr.io/r/base/format.html)

One-line-per-field summary (context, server, namespace, user).

#### Usage

    Kube$format(...)

#### Arguments

- `...`:

  Ignored.

------------------------------------------------------------------------

### Method [`print()`](https://rdrr.io/r/base/print.html)

Print the summary from `$format()`.

#### Usage

    Kube$print(...)

#### Arguments

- `...`:

  Ignored.

------------------------------------------------------------------------

### Method `clone()`

The objects of this class are cloneable with this method.

#### Usage

    Kube$clone(deep = FALSE)

#### Arguments

- `deep`:

  Whether to make a deep clone.

## Examples

``` r
# A sample kubeconfig shipped with the package. With no arguments,
# kube() reads $KUBECONFIG or ~/.kube/config.
sample <- system.file("extdata", "kubeconfig.yaml", package = "rk8s")
k <- kube(config_file = sample)
k
#> <Kube>
#>   context:   dev
#>   server:    https://127.0.0.1:6443
#>   namespace: default
#>   user:      dev-user
kube(config_file = sample, context = "prod")
#> <Kube>
#>   context:   prod
#>   server:    https://kubernetes.example.com:6443
#>   namespace: web
#>   user:      prod-user
if (FALSE) { # \dontrun{
# Needs a cluster to talk to:
kube_get(k, "pods")
} # }
```
