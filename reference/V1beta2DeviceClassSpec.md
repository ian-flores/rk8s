# V1beta2DeviceClassSpec

DeviceClassSpec is used in a DeviceClass to define what can be allocated
and how to configure it.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta2DeviceClassSpec$new(config = NULL, extended_resource_name = NULL,
      selectors = NULL)
    x <- V1beta2DeviceClassSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `config`:

  List of
  [V1beta2DeviceClassConfiguration](https://ian-flores.github.io/rk8s/reference/V1beta2DeviceClassConfiguration.md).

- `extended_resource_name`:

  String.

- `selectors`:

  List of
  [V1beta2DeviceSelector](https://ian-flores.github.io/rk8s/reference/V1beta2DeviceSelector.md).
