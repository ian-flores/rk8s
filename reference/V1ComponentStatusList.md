# V1ComponentStatusList

Status of all the conditions for the component as a list of
ComponentStatus objects. Deprecated: This API is deprecated in v1.19+

## Constructor


    V1ComponentStatusList$new(api_version = NULL, items = NULL, kind = NULL,
      metadata = NULL)
    x <- V1ComponentStatusList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1ComponentStatus](https://ian-flores.github.io/rk8s/reference/V1ComponentStatus.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
