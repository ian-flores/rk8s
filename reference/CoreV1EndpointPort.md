# CoreV1EndpointPort

EndpointPort is a tuple that describes a single port. Deprecated: This
API is deprecated in v1.33+.

## Constructor


    CoreV1EndpointPort$new(app_protocol = NULL, name = NULL, port = NULL,
      protocol = NULL)
    x <- CoreV1EndpointPort$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `app_protocol`:

  String.

- `name`:

  String.

- `port`:

  Integer. Required.

- `protocol`:

  String.
