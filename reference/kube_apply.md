# Server-side apply a manifest

Accepts a YAML/JSON file path, a YAML/JSON string, an R `list`, or a
generated model (e.g. `V1Deployment`). Sends a PATCH with
`Content-Type: application/apply-patch+yaml`, which is Kubernetes
"server-side apply". Multi-document YAML is supported.

## Usage

``` r
kube_apply(
  k,
  manifest,
  namespace = k$namespace,
  field_manager = k$field_manager,
  force = FALSE
)
```

## Arguments

- k:

  A [Kube](https://ian-flores.github.io/rk8s/reference/Kube.md) session.

- manifest:

  Path, string, list, or model object.

- namespace:

  Default namespace for documents that don't specify one.

- field_manager:

  Field manager (defaults to `k$field_manager`).

- force:

  If `TRUE`, take ownership of fields another field manager owns
  (server-side apply `force`) instead of failing with a 409 conflict.
  Your values win; the other manager loses those fields. An object read
  with
  [`kube_get()`](https://ian-flores.github.io/rk8s/reference/kube_get.md)
  can be changed and applied back: its `metadata$managedFields` (which
  server-side apply refuses) are dropped. Its `resourceVersion` is kept,
  so the apply fails with a 409 conflict if the object changed in the
  meantime; remove it to apply regardless.

## Value

Invisibly, the server's version of the object (class `rk8s_object`), or
a list of them when the manifest has several documents.

## Details

YAML sequences always stay arrays, so `command: ["sh"]` works. In a
manifest built in R, a length-one vector is sent as a scalar: write
fields that Kubernetes expects as arrays with
[`list()`](https://rdrr.io/r/base/list.html) or
[`I()`](https://rdrr.io/r/base/AsIs.html), e.g. `command = list("sh")`
or `command = I("sh")`. Vectors of length two or more are always sent as
arrays.

For a `v1` ConfigMap or Secret, every `data` and `stringData` value is
converted to a string before sending (`TRUE` -\> `"true"`, `3` -\>
`"3"`; YAML 1.1 `yes`/`no` read as logicals become `"true"`/`"false"`).
In YAML manifests, values that look like numbers keep their text exactly
(`1.10` stays `"1.10"`, `0755` stays `"0755"`). An `NA` value is an
error naming the key.

## Examples

``` r
if (FALSE) { # \dontrun{
k <- kube()
kube_apply(k, "deployment.yaml")
kube_apply(k, list(
  apiVersion = "v1", kind = "ConfigMap",
  metadata = list(name = "demo"),
  data = list(hello = "world", enabled = TRUE)
))
} # }
```
