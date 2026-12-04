# V1ContainerState

ContainerState holds a possible state of container. Only one of its
members may be specified. If none of them is specified, the default one
is ContainerStateWaiting.

## Constructor


    V1ContainerState$new(running = NULL, terminated = NULL, waiting = NULL)
    x <- V1ContainerState$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `running`:

  [V1ContainerStateRunning](https://ian-flores.github.io/rk8s/reference/V1ContainerStateRunning.md).

- `terminated`:

  [V1ContainerStateTerminated](https://ian-flores.github.io/rk8s/reference/V1ContainerStateTerminated.md).

- `waiting`:

  [V1ContainerStateWaiting](https://ian-flores.github.io/rk8s/reference/V1ContainerStateWaiting.md).
