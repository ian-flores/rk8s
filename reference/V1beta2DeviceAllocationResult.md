# V1beta2DeviceAllocationResult

DeviceAllocationResult is the result of allocating devices.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta2DeviceAllocationResult$new(config = NULL, results = NULL)
    x <- V1beta2DeviceAllocationResult$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `config`:

  List of
  [V1beta2DeviceAllocationConfiguration](https://ian-flores.github.io/rk8s/reference/V1beta2DeviceAllocationConfiguration.md).

- `results`:

  List of
  [V1beta2DeviceRequestAllocationResult](https://ian-flores.github.io/rk8s/reference/V1beta2DeviceRequestAllocationResult.md).
