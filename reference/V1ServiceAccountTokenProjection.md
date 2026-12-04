# V1ServiceAccountTokenProjection

ServiceAccountTokenProjection represents a projected service account
token volume. This projection can be used to insert a service account
token into the pods runtime filesystem for use against APIs (Kubernetes
API Server or otherwise).

## Constructor


    V1ServiceAccountTokenProjection$new(audience = NULL,
      expiration_seconds = NULL, path = NULL, user = NULL)
    x <- V1ServiceAccountTokenProjection$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `audience`:

  String.

- `expiration_seconds`:

  Integer.

- `path`:

  String. Required.

- `user`:

  Integer.
