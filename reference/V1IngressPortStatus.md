# V1IngressPortStatus

IngressPortStatus represents the error condition of a service port

## Constructor


    V1IngressPortStatus$new(error = NULL, port = NULL, protocol = NULL)
    x <- V1IngressPortStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `error`:

  String.

- `port`:

  Integer. Required.

- `protocol`:

  String. Required.
