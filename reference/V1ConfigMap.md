# V1ConfigMap

ConfigMap holds configuration data for pods to consume.

## Constructor


    V1ConfigMap$new(api_version = NULL, binary_data = NULL, data = NULL,
      immutable = NULL, kind = NULL, metadata = NULL)
    x <- V1ConfigMap$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `binary_data`:

  Named list of strings.

- `data`:

  Named list of strings.

- `immutable`:

  Logical.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).
