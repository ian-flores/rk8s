# V1Device

Device represents one individual hardware instance that can be selected
based on its attributes. Besides the name, exactly one field must be
set.

## Details

Added in Kubernetes 1.34; clusters on older releases don't serve it.

## Constructor


    V1Device$new(all_nodes = NULL, allow_multiple_allocations = NULL,
      attributes = NULL, binding_conditions = NULL,
      binding_failure_conditions = NULL, binds_to_node = NULL,
      capacity = NULL, consumes_counters = NULL, name = NULL,
      node_allocatable_resources = NULL, node_name = NULL,
      node_selector = NULL, taints = NULL)
    x <- V1Device$from_list(list(...))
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
  [V1DeviceAttribute](https://ian-flores.github.io/rk8s/reference/V1DeviceAttribute.md).

- `binding_conditions`:

  List of strings.

- `binding_failure_conditions`:

  List of strings.

- `binds_to_node`:

  Logical.

- `capacity`:

  Named list of
  [V1DeviceCapacity](https://ian-flores.github.io/rk8s/reference/V1DeviceCapacity.md).

- `consumes_counters`:

  List of
  [V1DeviceCounterConsumption](https://ian-flores.github.io/rk8s/reference/V1DeviceCounterConsumption.md).

- `name`:

  String. Required.

- `node_allocatable_resources`:

  Named list of
  [V1NodeAllocatableResource](https://ian-flores.github.io/rk8s/reference/V1NodeAllocatableResource.md).

- `node_name`:

  String.

- `node_selector`:

  [V1NodeSelector](https://ian-flores.github.io/rk8s/reference/V1NodeSelector.md).

- `taints`:

  List of
  [V1DeviceTaint](https://ian-flores.github.io/rk8s/reference/V1DeviceTaint.md).
