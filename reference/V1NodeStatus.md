# V1NodeStatus

NodeStatus is information about the current status of a node.

## Constructor


    V1NodeStatus$new(addresses = NULL, allocatable = NULL, capacity = NULL,
      conditions = NULL, config = NULL, daemon_endpoints = NULL,
      declared_features = NULL, features = NULL, images = NULL,
      node_info = NULL, phase = NULL, runtime_handlers = NULL,
      volumes_attached = NULL, volumes_in_use = NULL)
    x <- V1NodeStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `addresses`:

  List of
  [V1NodeAddress](https://ian-flores.github.io/rk8s/reference/V1NodeAddress.md).

- `allocatable`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `capacity`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `conditions`:

  List of
  [V1NodeCondition](https://ian-flores.github.io/rk8s/reference/V1NodeCondition.md).

- `config`:

  [V1NodeConfigStatus](https://ian-flores.github.io/rk8s/reference/V1NodeConfigStatus.md).

- `daemon_endpoints`:

  [V1NodeDaemonEndpoints](https://ian-flores.github.io/rk8s/reference/V1NodeDaemonEndpoints.md).

- `declared_features`:

  List of strings.

- `features`:

  [V1NodeFeatures](https://ian-flores.github.io/rk8s/reference/V1NodeFeatures.md).

- `images`:

  List of
  [V1ContainerImage](https://ian-flores.github.io/rk8s/reference/V1ContainerImage.md).

- `node_info`:

  [V1NodeSystemInfo](https://ian-flores.github.io/rk8s/reference/V1NodeSystemInfo.md).

- `phase`:

  String.

- `runtime_handlers`:

  List of
  [V1NodeRuntimeHandler](https://ian-flores.github.io/rk8s/reference/V1NodeRuntimeHandler.md).

- `volumes_attached`:

  List of
  [V1AttachedVolume](https://ian-flores.github.io/rk8s/reference/V1AttachedVolume.md).

- `volumes_in_use`:

  List of strings.
