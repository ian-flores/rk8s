# V1IngressBackend

IngressBackend describes all endpoints for a given service and port.

## Constructor


    V1IngressBackend$new(resource = NULL, service = NULL)
    x <- V1IngressBackend$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `resource`:

  [V1TypedLocalObjectReference](https://ian-flores.github.io/rk8s/reference/V1TypedLocalObjectReference.md).

- `service`:

  [V1IngressServiceBackend](https://ian-flores.github.io/rk8s/reference/V1IngressServiceBackend.md).
