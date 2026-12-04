# V1beta2ExactDeviceRequest

ExactDeviceRequest is a request for one or more identical devices.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta2ExactDeviceRequest$new(admin_access = NULL,
      allocation_mode = NULL, capacity = NULL, count = NULL,
      derived_attributes = NULL, device_class_name = NULL, selectors = NULL,
      tolerations = NULL)
    x <- V1beta2ExactDeviceRequest$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `admin_access`:

  Logical.

- `allocation_mode`:

  String.

- `capacity`:

  [V1beta2CapacityRequirements](https://ian-flores.github.io/rk8s/reference/V1beta2CapacityRequirements.md).

- `count`:

  Integer.

- `derived_attributes`:

  List of
  [V1beta2DeviceDerivedAttribute](https://ian-flores.github.io/rk8s/reference/V1beta2DeviceDerivedAttribute.md).

- `device_class_name`:

  String. Required.

- `selectors`:

  List of
  [V1beta2DeviceSelector](https://ian-flores.github.io/rk8s/reference/V1beta2DeviceSelector.md).

- `tolerations`:

  List of
  [V1beta2DeviceToleration](https://ian-flores.github.io/rk8s/reference/V1beta2DeviceToleration.md).
