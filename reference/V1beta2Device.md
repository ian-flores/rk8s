# V1beta2Device

Device represents one individual hardware instance that can be selected
based on its attributes. Besides the name, exactly one field must be
set.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta2Device$new(all_nodes = NULL, allow_multiple_allocations = NULL,
      attributes = NULL, binding_conditions = NULL,
      binding_failure_conditions = NULL, binds_to_node = NULL,
      capacity = NULL, consumes_counters = NULL, name = NULL,
      node_allocatable_resources = NULL, node_name = NULL,
      node_selector = NULL, taints = NULL)
    x <- V1beta2Device$from_list(list(...))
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
  [V1beta2DeviceAttribute](https://ian-flores.github.io/rk8s/reference/V1beta2DeviceAttribute.md).

- `binding_conditions`:

  List of strings.

- `binding_failure_conditions`:

  List of strings.

- `binds_to_node`:

  Logical.

- `capacity`:

  Named list of
  [V1beta2DeviceCapacity](https://ian-flores.github.io/rk8s/reference/V1beta2DeviceCapacity.md).

- `consumes_counters`:

  List of
  [V1beta2DeviceCounterConsumption](https://ian-flores.github.io/rk8s/reference/V1beta2DeviceCounterConsumption.md).

- `name`:

  String. Required.

- `node_allocatable_resources`:

  Named list of
  [V1beta2NodeAllocatableResource](https://ian-flores.github.io/rk8s/reference/V1beta2NodeAllocatableResource.md).

- `node_name`:

  String.

- `node_selector`:

  [V1NodeSelector](https://ian-flores.github.io/rk8s/reference/V1NodeSelector.md).

- `taints`:

  List of
  [V1beta2DeviceTaint](https://ian-flores.github.io/rk8s/reference/V1beta2DeviceTaint.md).
