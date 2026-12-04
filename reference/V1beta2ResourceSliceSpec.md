# V1beta2ResourceSliceSpec

ResourceSliceSpec contains the information published by the driver in
one ResourceSlice.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta2ResourceSliceSpec$new(all_nodes = NULL, devices = NULL,
      driver = NULL, node_name = NULL, node_selector = NULL,
      partition_type_attribute = NULL, per_device_node_selection = NULL,
      pool = NULL, shared_counters = NULL, skip_node_operations = NULL)
    x <- V1beta2ResourceSliceSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `all_nodes`:

  Logical.

- `devices`:

  List of
  [V1beta2Device](https://ian-flores.github.io/rk8s/reference/V1beta2Device.md).

- `driver`:

  String. Required.

- `node_name`:

  String.

- `node_selector`:

  [V1NodeSelector](https://ian-flores.github.io/rk8s/reference/V1NodeSelector.md).

- `partition_type_attribute`:

  String.

- `per_device_node_selection`:

  Logical.

- `pool`:

  [V1beta2ResourcePool](https://ian-flores.github.io/rk8s/reference/V1beta2ResourcePool.md).
  Required.

- `shared_counters`:

  List of
  [V1beta2CounterSet](https://ian-flores.github.io/rk8s/reference/V1beta2CounterSet.md).

- `skip_node_operations`:

  List of strings.
