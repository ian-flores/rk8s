# V1beta2DeviceAllocationConfiguration

DeviceAllocationConfiguration gets embedded in an AllocationResult.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta2DeviceAllocationConfiguration$new(opaque = NULL, requests = NULL,
      source = NULL)
    x <- V1beta2DeviceAllocationConfiguration$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `opaque`:

  [V1beta2OpaqueDeviceConfiguration](https://ian-flores.github.io/rk8s/reference/V1beta2OpaqueDeviceConfiguration.md).

- `requests`:

  List of strings.

- `source`:

  String. Required.
