# V1beta1AllocationResult

AllocationResult contains attributes of an allocated resource.

## Details

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1beta1AllocationResult$new(allocation_timestamp = NULL, devices = NULL,
      node_selector = NULL)
    x <- V1beta1AllocationResult$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `allocation_timestamp`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `devices`:

  [V1beta1DeviceAllocationResult](https://ian-flores.github.io/rk8s/reference/V1beta1DeviceAllocationResult.md).

- `node_selector`:

  [V1NodeSelector](https://ian-flores.github.io/rk8s/reference/V1NodeSelector.md).
