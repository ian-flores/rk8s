# V1ResourceClaimStatus

ResourceClaimStatus tracks whether the resource has been allocated and
what the result of that was.

## Details

Added in Kubernetes 1.34; clusters on older releases don't serve it.

## Constructor


    V1ResourceClaimStatus$new(allocation = NULL, devices = NULL,
      reserved_for = NULL)
    x <- V1ResourceClaimStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `allocation`:

  [V1AllocationResult](https://ian-flores.github.io/rk8s/reference/V1AllocationResult.md).

- `devices`:

  List of
  [V1AllocatedDeviceStatus](https://ian-flores.github.io/rk8s/reference/V1AllocatedDeviceStatus.md).

- `reserved_for`:

  List of
  [V1ResourceClaimConsumerReference](https://ian-flores.github.io/rk8s/reference/V1ResourceClaimConsumerReference.md).
