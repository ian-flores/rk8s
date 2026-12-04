# V1beta1AllocatedDeviceStatus

AllocatedDeviceStatus contains the status of an allocated device, if the
driver chooses to report it. This may include driver-specific
information.

## Details

The combination of Driver, Pool, Device, and ShareID must match the
corresponding key in Status.Allocation.Devices.

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1beta1AllocatedDeviceStatus$new(conditions = NULL, data = NULL,
      device = NULL, driver = NULL, network_data = NULL, pool = NULL,
      share_id = NULL)
    x <- V1beta1AllocatedDeviceStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `conditions`:

  List of
  [V1Condition](https://ian-flores.github.io/rk8s/reference/V1Condition.md).

- `data`:

  [RawExtension](https://ian-flores.github.io/rk8s/reference/RawExtension.md).

- `device`:

  String. Required.

- `driver`:

  String. Required.

- `network_data`:

  [V1beta1NetworkDeviceData](https://ian-flores.github.io/rk8s/reference/V1beta1NetworkDeviceData.md).

- `pool`:

  String. Required.

- `share_id`:

  String.
