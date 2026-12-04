# V1GRPCAction

GRPCAction specifies an action involving a GRPC service.

## Constructor


    V1GRPCAction$new(mode = NULL, port = NULL, service = NULL)
    x <- V1GRPCAction$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `mode`:

  String.

- `port`:

  Integer. Required.

- `service`:

  String.
