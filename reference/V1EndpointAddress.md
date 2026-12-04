# V1EndpointAddress

EndpointAddress is a tuple that describes single IP address. Deprecated:
This API is deprecated in v1.33+.

## Constructor


    V1EndpointAddress$new(hostname = NULL, ip = NULL, node_name = NULL,
      target_ref = NULL)
    x <- V1EndpointAddress$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `hostname`:

  String.

- `ip`:

  String. Required.

- `node_name`:

  String.

- `target_ref`:

  [V1ObjectReference](https://ian-flores.github.io/rk8s/reference/V1ObjectReference.md).
