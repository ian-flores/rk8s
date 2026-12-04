# V1NodeConfigSource

NodeConfigSource specifies a source of node configuration. Exactly one
subfield (excluding metadata) must be non-nil. This API is deprecated
since 1.22

## Constructor


    V1NodeConfigSource$new(config_map = NULL)
    x <- V1NodeConfigSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `config_map`:

  [V1ConfigMapNodeConfigSource](https://ian-flores.github.io/rk8s/reference/V1ConfigMapNodeConfigSource.md).
