# V1DeviceClass

DeviceClass is a vendor- or admin-provided resource that contains device
configuration and selectors. It can be referenced in the device requests
of a claim to apply these presets. Cluster scoped.

## Details

Added in Kubernetes 1.34; clusters on older releases don't serve it.

## Constructor


    V1DeviceClass$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL)
    x <- V1DeviceClass$from_list(list(...))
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

  [V1DeviceClassSpec](https://ian-flores.github.io/rk8s/reference/V1DeviceClassSpec.md).
