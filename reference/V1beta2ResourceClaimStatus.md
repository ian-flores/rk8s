# V1beta2ResourceClaimStatus

ResourceClaimStatus tracks whether the resource has been allocated and
what the result of that was.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta2ResourceClaimStatus$new(allocation = NULL, devices = NULL,
      reserved_for = NULL)
    x <- V1beta2ResourceClaimStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `allocation`:

  [V1beta2AllocationResult](https://ian-flores.github.io/rk8s/reference/V1beta2AllocationResult.md).

- `devices`:

  List of
  [V1beta2AllocatedDeviceStatus](https://ian-flores.github.io/rk8s/reference/V1beta2AllocatedDeviceStatus.md).

- `reserved_for`:

  List of
  [V1beta2ResourceClaimConsumerReference](https://ian-flores.github.io/rk8s/reference/V1beta2ResourceClaimConsumerReference.md).
