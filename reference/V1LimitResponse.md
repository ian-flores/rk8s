# V1LimitResponse

LimitResponse defines how to handle requests that can not be executed
right now.

## Details

Added in Kubernetes 1.29; clusters on older releases don't serve it.

## Constructor


    V1LimitResponse$new(queuing = NULL, type = NULL)
    x <- V1LimitResponse$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `queuing`:

  [V1QueuingConfiguration](https://ian-flores.github.io/rk8s/reference/V1QueuingConfiguration.md).

- `type`:

  String. Required.
