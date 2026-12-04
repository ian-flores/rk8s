# V1VolumeAttributesClass

VolumeAttributesClass represents a specification of mutable volume
attributes defined by the CSI driver. The class can be specified during
dynamic provisioning of PersistentVolumeClaims, and changed in the
PersistentVolumeClaim spec after provisioning.

## Details

Added in Kubernetes 1.34; clusters on older releases don't serve it.

## Constructor


    V1VolumeAttributesClass$new(api_version = NULL, driver_name = NULL,
      kind = NULL, metadata = NULL, parameters = NULL)
    x <- V1VolumeAttributesClass$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `driver_name`:

  String. Required.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `parameters`:

  Named list of strings.
