# V1IngressServiceBackend

IngressServiceBackend references a Kubernetes Service as a Backend.

## Constructor


    V1IngressServiceBackend$new(name = NULL, port = NULL)
    x <- V1IngressServiceBackend$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `name`:

  String. Required.

- `port`:

  [V1ServiceBackendPort](https://ian-flores.github.io/rk8s/reference/V1ServiceBackendPort.md).
