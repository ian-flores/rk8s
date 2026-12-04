# V1beta2DeviceClaimConfiguration

DeviceClaimConfiguration is used for configuration parameters in
DeviceClaim.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta2DeviceClaimConfiguration$new(opaque = NULL, requests = NULL)
    x <- V1beta2DeviceClaimConfiguration$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `opaque`:

  [V1beta2OpaqueDeviceConfiguration](https://ian-flores.github.io/rk8s/reference/V1beta2OpaqueDeviceConfiguration.md).

- `requests`:

  List of strings.
