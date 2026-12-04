# V1Scale

Scale represents a scaling request for a resource.

## Constructor


    V1Scale$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL, status = NULL)
    x <- V1Scale$from_list(list(...))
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

  [V1ScaleSpec](https://ian-flores.github.io/rk8s/reference/V1ScaleSpec.md).

- `status`:

  [V1ScaleStatus](https://ian-flores.github.io/rk8s/reference/V1ScaleStatus.md).
