# StorageV1TokenRequest

TokenRequest contains parameters of a service account token.

## Constructor


    StorageV1TokenRequest$new(audience = NULL, expiration_seconds = NULL)
    x <- StorageV1TokenRequest$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `audience`:

  String. Required.

- `expiration_seconds`:

  Integer.
