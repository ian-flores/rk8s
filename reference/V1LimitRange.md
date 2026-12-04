# V1LimitRange

LimitRange sets resource usage limits for each kind of resource in a
Namespace.

## Constructor


    V1LimitRange$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL)
    x <- V1LimitRange$from_list(list(...))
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

  [V1LimitRangeSpec](https://ian-flores.github.io/rk8s/reference/V1LimitRangeSpec.md).
