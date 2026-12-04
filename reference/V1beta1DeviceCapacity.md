# V1beta1DeviceCapacity

DeviceCapacity describes a quantity associated with a device.

## Details

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1beta1DeviceCapacity$new(request_policy = NULL, value = NULL)
    x <- V1beta1DeviceCapacity$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `request_policy`:

  [V1beta1CapacityRequestPolicy](https://ian-flores.github.io/rk8s/reference/V1beta1CapacityRequestPolicy.md).

- `value`:

  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).
  Required.
