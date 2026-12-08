# Dynamic (untyped) Kubernetes client

Dynamic (untyped) Kubernetes client

Dynamic (untyped) Kubernetes client

## Details

Discovers the API surface at runtime (GVR -\> REST path) via `/api` and
`/apis/*` discovery endpoints and exposes CRUD for any resource,
including CustomResourceDefinitions. Mirrors
`kubernetes.dynamic.DynamicClient` in the Python client and
`dynamic.Interface` in client-go.

Discovery is cached on first access; call `$invalidate_cache()` after
installing a CRD.

`$resource()` returns a `DynamicResource` with these methods:

- `list(namespace = NULL, label_selector, field_selector, ..., page_size)`:
  every page of the collection, combined. `namespace = NULL` lists
  across all namespaces. Each item has `apiVersion` and `kind` filled
  in.

- `get(name, namespace)`, `create(body, namespace)`,
  `replace(name, body, namespace)`,
  `patch(name, body, namespace, patch_type)`,
  `delete(name, namespace, body)`: single-object calls. On a namespaced
  resource a `NULL` namespace falls back to the resource's
  `default_namespace` field (set by
  [`kube()`](https://ian-flores.github.io/rk8s/reference/Kube.md)
  sessions to the session namespace) and otherwise is an error.

- `watch(namespace = NULL, callback, ...)`: a
  [Watch](https://ian-flores.github.io/rk8s/reference/Watch.md); `NULL`
  watches all namespaces.

## Public fields

- `client`:

  The underlying
  [ApiClient](https://ian-flores.github.io/rk8s/reference/ApiClient.md).

## Methods

### Public methods

- [`DynamicClient$new()`](#method-DynamicClient-new)

- [`DynamicClient$resource()`](#method-DynamicClient-resource)

- [`DynamicClient$api_resources()`](#method-DynamicClient-api_resources)

- [`DynamicClient$resolve()`](#method-DynamicClient-resolve)

- [`DynamicClient$invalidate_cache()`](#method-DynamicClient-invalidate_cache)

- [`DynamicClient$clone()`](#method-DynamicClient-clone)

------------------------------------------------------------------------

### Method `new()`

#### Usage

    DynamicClient$new(client)

#### Arguments

- `client`:

  An
  [ApiClient](https://ian-flores.github.io/rk8s/reference/ApiClient.md).

------------------------------------------------------------------------

### Method `resource()`

Look up a resource by apiVersion+kind. Returns a `DynamicResource`
object with `get/list/create/patch/replace/delete` methods.

#### Usage

    DynamicClient$resource(api_version, kind)

#### Arguments

- `api_version`:

  E.g. "v1", "apps/v1", "example.com/v1".

- `kind`:

  E.g. "Pod", "Deployment", "MyCustomResource". Matched exactly first,
  then case-insensitively against the kind and the plural name.

------------------------------------------------------------------------

### Method `api_resources()`

Every resource the server offers, at each API group's preferred version
(what `kubectl api-resources` shows). Subresources such as `pods/log`
are left out.

#### Usage

    DynamicClient$api_resources(refresh = FALSE)

#### Arguments

- `refresh`:

  If `TRUE`, re-run discovery instead of using the cache.

#### Returns

A list of entries with `name`, `singular_name`, `short_names`, `kind`,
`group`, `version`, `api_version`, `namespaced`, `verbs`.

------------------------------------------------------------------------

### Method `resolve()`

Resolve a name the way `kubectl` does: plural (`"deployments"`),
singular (`"deployment"`), short name (`"deploy"`), kind
(`"Deployment"`), or any of those qualified by group
(`"deployments.apps"`). Matching is case-insensitive and uses discovery.
Signals an `rk8s_unknown_resource` error with close matches when nothing
matches.

#### Usage

    DynamicClient$resolve(name)

#### Arguments

- `name`:

  The name to resolve.

#### Returns

`list(apiVersion, kind)`.

------------------------------------------------------------------------

### Method `invalidate_cache()`

Invalidate the discovery cache.

#### Usage

    DynamicClient$invalidate_cache()

------------------------------------------------------------------------

### Method `clone()`

The objects of this class are cloneable with this method.

#### Usage

    DynamicClient$clone(deep = FALSE)

#### Arguments

- `deep`:

  Whether to make a deep clone.

## Examples

``` r
sample <- system.file("extdata", "kubeconfig.yaml", package = "rk8s")
client <- new_client_from_config(sample)
dc <- DynamicClient$new(client)

if (FALSE) { # \dontrun{
# Resources are looked up through API discovery, which needs a cluster.
# Built-in:
pods <- dc$resource("v1", "Pod")
pods$list(namespace = "kube-system")

# CustomResource:
foos <- dc$resource("example.com/v1", "Foo")
foos$get("my-foo", namespace = "default")

# By name, the way kubectl resolves them:
dc$resolve("deploy")
} # }
```
