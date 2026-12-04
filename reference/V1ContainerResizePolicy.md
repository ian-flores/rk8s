# V1ContainerResizePolicy

ContainerResizePolicy represents resource resize policy for the
container.

## Constructor


    V1ContainerResizePolicy$new(resource_name = NULL, restart_policy = NULL)
    x <- V1ContainerResizePolicy$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `resource_name`:

  String. Required.

- `restart_policy`:

  String. Required.
