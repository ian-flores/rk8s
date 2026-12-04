# V1ContainerPort

ContainerPort represents a network port in a single container.

## Constructor


    V1ContainerPort$new(container_port = NULL, host_ip = NULL,
      host_port = NULL, name = NULL, protocol = NULL)
    x <- V1ContainerPort$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `container_port`:

  Integer. Required.

- `host_ip`:

  String.

- `host_port`:

  Integer.

- `name`:

  String.

- `protocol`:

  String.
