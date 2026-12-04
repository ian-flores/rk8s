# V1DeviceClaim

DeviceClaim defines how to request devices with a ResourceClaim.

## Details

Added in Kubernetes 1.34; clusters on older releases don't serve it.

## Constructor


    V1DeviceClaim$new(config = NULL, constraints = NULL, requests = NULL)
    x <- V1DeviceClaim$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `config`:

  List of
  [V1DeviceClaimConfiguration](https://ian-flores.github.io/rk8s/reference/V1DeviceClaimConfiguration.md).

- `constraints`:

  List of
  [V1DeviceConstraint](https://ian-flores.github.io/rk8s/reference/V1DeviceConstraint.md).

- `requests`:

  List of
  [V1DeviceRequest](https://ian-flores.github.io/rk8s/reference/V1DeviceRequest.md).
