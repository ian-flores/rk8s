# V1FlowSchema

FlowSchema defines the schema of a group of flows. Note that a flow is
made up of a set of inbound API requests with similar attributes and is
identified by a pair of strings: the name of the FlowSchema and a "flow
distinguisher".

## Details

Added in Kubernetes 1.29; clusters on older releases don't serve it.

## Constructor


    V1FlowSchema$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL, status = NULL)
    x <- V1FlowSchema$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `spec`:

  [V1FlowSchemaSpec](https://ian-flores.github.io/rk8s/reference/V1FlowSchemaSpec.md).
  Required.

- `status`:

  [V1FlowSchemaStatus](https://ian-flores.github.io/rk8s/reference/V1FlowSchemaStatus.md).
