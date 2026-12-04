# V1beta1DeviceRequestAllocationResult

DeviceRequestAllocationResult contains the allocation result for one
request.

## Details

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1beta1DeviceRequestAllocationResult$new(admin_access = NULL,
      binding_conditions = NULL, binding_failure_conditions = NULL,
      consumed_capacity = NULL, device = NULL, driver = NULL, pool = NULL,
      request = NULL, share_id = NULL, skip_node_operations = NULL,
      tolerations = NULL)
    x <- V1beta1DeviceRequestAllocationResult$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `admin_access`:

  Logical.

- `binding_conditions`:

  List of strings.

- `binding_failure_conditions`:

  List of strings.

- `consumed_capacity`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `device`:

  String. Required.

- `driver`:

  String. Required.

- `pool`:

  String. Required.

- `request`:

  String. Required.

- `share_id`:

  String.

- `skip_node_operations`:

  List of strings.

- `tolerations`:

  List of
  [V1beta1DeviceToleration](https://ian-flores.github.io/rk8s/reference/V1beta1DeviceToleration.md).
