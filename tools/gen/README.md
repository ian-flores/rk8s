# rk8s code generator

Reads a Kubernetes OpenAPI v2 (swagger.json) specification and writes R6
model classes and per-tag API classes into `R/`.

## Run

```bash
Rscript tools/gen/generate.R [spec.json] [out_dir]
```

Defaults: spec = `tools/gen/spec/swagger.json`, out_dir = `R`.

Generated file prefixes:

- `R/gen_model_<Name>.R` — help page of one model class per OpenAPI
  definition
- `R/gen_api_<Name>Api.R` — help page of one API class per OpenAPI tag
- `R/gen_tables.R` — what the classes are built from (see below)

Existing `R/gen_*` files are removed before regeneration, so renames
and deletions in the upstream spec are reflected. Exports are
re-inserted into `NAMESPACE` between the sentinel lines
`# >>> generated exports ...` / `# <<< generated exports <<<`.

## Classes are built from tables at load time

The generator doesn't write class code. It writes:

- `R/gen_tables.R`: two R lists, `.gen_models` (each model's fields: JSON
  key, R name, kind and class) and `.gen_apis` (each API method's path,
  HTTP method, parameters, body, response class and content types).
- `R/gen_model_<Name>.R` and `R/gen_api_<Name>Api.R`: the help page of
  each class, on a `NULL` block, and a placeholder binding (`V1Pod <-
  NULL`) for R CMD check.

`R/typed_classes.R` builds the R6 classes from the tables with one shared
implementation (`make_model_class()`, `make_api_class()`), and `.onLoad()`
(`R/zzz.R`) binds each class name to a promise, so a class is built the
first time it's used.

Two reasons. An R6 class built at install time is saved with its own copy
of R6's internals (about 35 KB compressed), and ~900 hand-unrolled class
definitions were most of the rest: together they made the installed
package 34 MB. And one implementation is easier to get right than 900
copies; changing how models serialize means editing `R/typed_classes.R`,
not the generator's string templates.

## Kubernetes versions

The generated classes come from one Kubernetes release, recorded in
`tools/gen/spec/VERSION` and reported by `kube_version()`. To move to
another release:

```bash
tools/gen/bump-spec.sh 1.37
```

It downloads that release's spec, updates `VERSION`, regenerates, and
lists the classes added and removed for NEWS. The spec is checked in so
regeneration is reproducible.

rk8s supports the Kubernetes releases upstream still maintains (three
at a time, about 14 months each; see https://kubernetes.io/releases/).
The classes come from the newest of them, and the integration tests run
on each. `tools/gen/update-k8s-matrix.sh` sets the integration matrix to
those releases.

The weekly `k8s-release` workflow runs both scripts and opens a pull
request from the `k8s-release` branch when anything changed. It can't
know which kind release a new Kubernetes release needs, so if the
integration job can't start the cluster, update kind in
`integration.yaml`. Add the class changes it lists to NEWS before
merging. Pull requests opened with the default token don't start CI;
a `K8S_RELEASE_TOKEN` secret avoids that (see the workflow).

Clusters on other releases work too:

- The verbs and `DynamicClient` find resources through the cluster's
  discovery API, so they reach whatever the cluster serves.
- Stable APIs only gain fields between releases. A model read from a
  newer cluster keeps the fields it doesn't know (in `$.unknown`) and
  writes them back in `$to_list()`, so a read-modify-write loses nothing.
- Alpha and beta APIs come and go; a regeneration drops the classes of
  those removed upstream. The verbs still reach them on clusters that
  serve them.

## Release history in the docs

`tools/gen/since.tsv` records the Kubernetes release each definition and
operation first appeared in (from 1.28 on; anything in 1.27 has no
entry). The generator adds "Added in Kubernetes X" to those classes and
methods, so users on older clusters can see what their cluster serves.
`bump-spec.sh` updates it for every release it moves past; to rebuild it:

```bash
Rscript tools/gen/since.R 1.27 1.37
```

## Stable class names

`tools/gen/names.tsv` records every class name released. The generator
reuses those names and never hands a released name to a different
definition. Only definitions new to the spec get a name computed, and a
new one that collides with an existing name gets its group as a prefix.
Without this, Kubernetes 1.34 (which added `resource.k8s.io/v1`
`ResourceClaim`) would have renamed core's `V1ResourceClaim` to
`CoreV1ResourceClaim`. Commit `names.tsv` with the regenerated code.

## Naming

- `io.k8s.api.core.v1.Pod` → `V1Pod`
- `io.k8s.apimachinery.pkg.apis.meta.v1.ObjectMeta` → `V1ObjectMeta`
- Ambiguous short names are disambiguated by prepending the group
  (e.g. `CoreV1Event` vs. `EventsV1Event`).
- Operation IDs like `listCoreV1NamespacedPod` on `CoreV1Api` collapse
  to `list_namespaced_pod` — the class prefix is stripped and the
  rest is snake-cased, matching the Python client.
- Non-identifier JSON keys like `$ref`, `$schema`, and
  `x-kubernetes-*` are mangled to `_ref`, `_schema`,
  `x_kubernetes_*` while preserving the original key on the wire.
- Unstructured scalar types (`IntOrString`, `Quantity`, `Time`,
  `MicroTime`, `FieldsV1`, `RawExtension`, `JSON`, `Patch`, the various
  `JSONSchemaPropsOr*` union types) are emitted as `$value`-bearing
  wrappers that serialize as their raw value.
