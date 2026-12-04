# V1PersistentVolume

PersistentVolume (PV) is a storage resource provisioned by an
administrator. It is analogous to a node. More info:
https://kubernetes.io/docs/concepts/storage/persistent-volumes

## Constructor


    V1PersistentVolume$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL, status = NULL)
    x <- V1PersistentVolume$from_list(list(...))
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

  [V1PersistentVolumeSpec](https://ian-flores.github.io/rk8s/reference/V1PersistentVolumeSpec.md).

- `status`:

  [V1PersistentVolumeStatus](https://ian-flores.github.io/rk8s/reference/V1PersistentVolumeStatus.md).
