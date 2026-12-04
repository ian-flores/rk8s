# V1ContainerStateTerminated

ContainerStateTerminated is a terminated state of a container.

## Constructor


    V1ContainerStateTerminated$new(container_id = NULL, exit_code = NULL,
      finished_at = NULL, message = NULL, reason = NULL, signal = NULL,
      started_at = NULL)
    x <- V1ContainerStateTerminated$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `container_id`:

  String.

- `exit_code`:

  Integer. Required.

- `finished_at`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `message`:

  String.

- `reason`:

  String.

- `signal`:

  Integer.

- `started_at`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).
