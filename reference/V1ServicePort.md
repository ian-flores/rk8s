# V1ServicePort

ServicePort contains information on service's port.

## Constructor


    V1ServicePort$new(app_protocol = NULL, name = NULL, node_port = NULL,
      port = NULL, protocol = NULL, target_port = NULL)
    x <- V1ServicePort$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `app_protocol`:

  String.

- `name`:

  String.

- `node_port`:

  Integer.

- `port`:

  Integer. Required.

- `protocol`:

  String.

- `target_port`:

  [IntOrString](https://ian-flores.github.io/rk8s/reference/IntOrString.md).
