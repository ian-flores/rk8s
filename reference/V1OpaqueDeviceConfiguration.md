# V1OpaqueDeviceConfiguration

OpaqueDeviceConfiguration contains configuration parameters for a driver
in a format defined by the driver vendor.

## Details

Added in Kubernetes 1.34; clusters on older releases don't serve it.

## Constructor


    V1OpaqueDeviceConfiguration$new(driver = NULL, parameters = NULL)
    x <- V1OpaqueDeviceConfiguration$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `driver`:

  String. Required.

- `parameters`:

  [RawExtension](https://ian-flores.github.io/rk8s/reference/RawExtension.md).
  Required.
