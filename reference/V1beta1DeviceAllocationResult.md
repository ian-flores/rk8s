# V1beta1DeviceAllocationResult

DeviceAllocationResult is the result of allocating devices.

## Details

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1beta1DeviceAllocationResult$new(config = NULL, results = NULL)
    x <- V1beta1DeviceAllocationResult$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `config`:

  List of
  [V1beta1DeviceAllocationConfiguration](https://ian-flores.github.io/rk8s/reference/V1beta1DeviceAllocationConfiguration.md).

- `results`:

  List of
  [V1beta1DeviceRequestAllocationResult](https://ian-flores.github.io/rk8s/reference/V1beta1DeviceRequestAllocationResult.md).
