# V1beta1BasicDevice

BasicDevice defines one device instance.

## Details

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1beta1BasicDevice$new(all_nodes = NULL,
      allow_multiple_allocations = NULL, attributes = NULL,
      binding_conditions = NULL, binding_failure_conditions = NULL,
      binds_to_node = NULL, capacity = NULL, consumes_counters = NULL,
      node_allocatable_resources = NULL, node_name = NULL,
      node_selector = NULL, taints = NULL)
    x <- V1beta1BasicDevice$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `all_nodes`:

  Logical.

- `allow_multiple_allocations`:

  Logical.

- `attributes`:

  Named list of
  [V1beta1DeviceAttribute](https://ian-flores.github.io/rk8s/reference/V1beta1DeviceAttribute.md).

- `binding_conditions`:

  List of strings.

- `binding_failure_conditions`:

  List of strings.

- `binds_to_node`:

  Logical.

- `capacity`:

  Named list of
  [V1beta1DeviceCapacity](https://ian-flores.github.io/rk8s/reference/V1beta1DeviceCapacity.md).

- `consumes_counters`:

  List of
  [V1beta1DeviceCounterConsumption](https://ian-flores.github.io/rk8s/reference/V1beta1DeviceCounterConsumption.md).

- `node_allocatable_resources`:

  Named list of
  [V1beta1NodeAllocatableResource](https://ian-flores.github.io/rk8s/reference/V1beta1NodeAllocatableResource.md).

- `node_name`:

  String.

- `node_selector`:

  [V1NodeSelector](https://ian-flores.github.io/rk8s/reference/V1NodeSelector.md).

- `taints`:

  List of
  [V1beta1DeviceTaint](https://ian-flores.github.io/rk8s/reference/V1beta1DeviceTaint.md).
