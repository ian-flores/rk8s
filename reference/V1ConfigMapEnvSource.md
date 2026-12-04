# V1ConfigMapEnvSource

ConfigMapEnvSource selects a ConfigMap to populate the environment
variables with.

## Details

The contents of the target ConfigMap's Data field will represent the
key-value pairs as environment variables. Keys in the BinaryData field
are not currently propagated to container env vars.

## Constructor


    V1ConfigMapEnvSource$new(name = NULL, optional = NULL)
    x <- V1ConfigMapEnvSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `name`:

  String.

- `optional`:

  Logical.
