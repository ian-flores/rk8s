# V1ContainerStatus

ContainerStatus contains details for the current status of this
container.

## Constructor


    V1ContainerStatus$new(allocated_resources = NULL,
      allocated_resources_status = NULL, container_id = NULL, image = NULL,
      image_id = NULL, last_state = NULL, name = NULL, ready = NULL,
      resources = NULL, restart_count = NULL, started = NULL, state = NULL,
      stop_signal = NULL, user = NULL, volume_mounts = NULL)
    x <- V1ContainerStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `allocated_resources`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `allocated_resources_status`:

  List of
  [V1ResourceStatus](https://ian-flores.github.io/rk8s/reference/V1ResourceStatus.md).

- `container_id`:

  String.

- `image`:

  String. Required.

- `image_id`:

  String. Required.

- `last_state`:

  [V1ContainerState](https://ian-flores.github.io/rk8s/reference/V1ContainerState.md).

- `name`:

  String. Required.

- `ready`:

  Logical. Required.

- `resources`:

  [V1ResourceRequirements](https://ian-flores.github.io/rk8s/reference/V1ResourceRequirements.md).

- `restart_count`:

  Integer. Required.

- `started`:

  Logical.

- `state`:

  [V1ContainerState](https://ian-flores.github.io/rk8s/reference/V1ContainerState.md).

- `stop_signal`:

  String.

- `user`:

  [V1ContainerUser](https://ian-flores.github.io/rk8s/reference/V1ContainerUser.md).

- `volume_mounts`:

  List of
  [V1VolumeMountStatus](https://ian-flores.github.io/rk8s/reference/V1VolumeMountStatus.md).
