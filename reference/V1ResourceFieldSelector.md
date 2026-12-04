# V1ResourceFieldSelector

ResourceFieldSelector represents container resources (cpu, memory) and
their output format

## Constructor


    V1ResourceFieldSelector$new(container_name = NULL, divisor = NULL,
      resource = NULL)
    x <- V1ResourceFieldSelector$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `container_name`:

  String.

- `divisor`:

  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `resource`:

  String. Required.
