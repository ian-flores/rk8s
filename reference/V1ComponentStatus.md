# V1ComponentStatus

ComponentStatus (and ComponentStatusList) holds the cluster validation
info. Deprecated: This API is deprecated in v1.19+

## Constructor


    V1ComponentStatus$new(api_version = NULL, conditions = NULL,
      kind = NULL, metadata = NULL)
    x <- V1ComponentStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `conditions`:

  List of
  [V1ComponentCondition](https://ian-flores.github.io/rk8s/reference/V1ComponentCondition.md).

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).
