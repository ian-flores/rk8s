# V1beta1DeviceRequest

DeviceRequest is a request for devices required for a claim. This is
typically a request for a single resource like a device, but can also
ask for several identical devices.

## Details

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1beta1DeviceRequest$new(admin_access = NULL, allocation_mode = NULL,
      capacity = NULL, count = NULL, derived_attributes = NULL,
      device_class_name = NULL, first_available = NULL, name = NULL,
      selectors = NULL, tolerations = NULL)
    x <- V1beta1DeviceRequest$from_list(list(...))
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

  [V1beta1CapacityRequirements](https://ian-flores.github.io/rk8s/reference/V1beta1CapacityRequirements.md).

- `count`:

  Integer.

- `derived_attributes`:

  List of
  [V1beta1DeviceDerivedAttribute](https://ian-flores.github.io/rk8s/reference/V1beta1DeviceDerivedAttribute.md).

- `device_class_name`:

  String.

- `first_available`:

  List of
  [V1beta1DeviceSubRequest](https://ian-flores.github.io/rk8s/reference/V1beta1DeviceSubRequest.md).

- `name`:

  String. Required.

- `selectors`:

  List of
  [V1beta1DeviceSelector](https://ian-flores.github.io/rk8s/reference/V1beta1DeviceSelector.md).

- `tolerations`:

  List of
  [V1beta1DeviceToleration](https://ian-flores.github.io/rk8s/reference/V1beta1DeviceToleration.md).
