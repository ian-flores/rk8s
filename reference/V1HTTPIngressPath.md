# V1HTTPIngressPath

HTTPIngressPath associates a path with a backend. Incoming urls matching
the path are forwarded to the backend.

## Constructor


    V1HTTPIngressPath$new(backend = NULL, path = NULL, path_type = NULL)
    x <- V1HTTPIngressPath$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `backend`:

  [V1IngressBackend](https://ian-flores.github.io/rk8s/reference/V1IngressBackend.md).
  Required.

- `path`:

  String.

- `path_type`:

  String. Required.
