# V1beta2DeviceClass

DeviceClass is a vendor- or admin-provided resource that contains device
configuration and selectors. It can be referenced in the device requests
of a claim to apply these presets. Cluster scoped.

## Details

This is an alpha type and requires enabling the
DynamicResourceAllocation feature gate.

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta2DeviceClass$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL)
    x <- V1beta2DeviceClass$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `spec`:

  [V1beta2DeviceClassSpec](https://ian-flores.github.io/rk8s/reference/V1beta2DeviceClassSpec.md).
