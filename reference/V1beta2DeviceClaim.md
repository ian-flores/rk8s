# V1beta2DeviceClaim

DeviceClaim defines how to request devices with a ResourceClaim.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta2DeviceClaim$new(config = NULL, constraints = NULL,
      requests = NULL)
    x <- V1beta2DeviceClaim$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `config`:

  List of
  [V1beta2DeviceClaimConfiguration](https://ian-flores.github.io/rk8s/reference/V1beta2DeviceClaimConfiguration.md).

- `constraints`:

  List of
  [V1beta2DeviceConstraint](https://ian-flores.github.io/rk8s/reference/V1beta2DeviceConstraint.md).

- `requests`:

  List of
  [V1beta2DeviceRequest](https://ian-flores.github.io/rk8s/reference/V1beta2DeviceRequest.md).
