# V1EndpointsList

EndpointsList is a list of endpoints. Deprecated: This API is deprecated
in v1.33+.

## Constructor


    V1EndpointsList$new(api_version = NULL, items = NULL, kind = NULL,
      metadata = NULL)
    x <- V1EndpointsList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1Endpoints](https://ian-flores.github.io/rk8s/reference/V1Endpoints.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
