# V1CSIVolumeSource

Represents a source location of a volume to mount, managed by an
external CSI driver

## Constructor


    V1CSIVolumeSource$new(driver = NULL, fs_type = NULL,
      node_publish_secret_ref = NULL, read_only = NULL,
      volume_attributes = NULL)
    x <- V1CSIVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `driver`:

  String. Required.

- `fs_type`:

  String.

- `node_publish_secret_ref`:

  [V1LocalObjectReference](https://ian-flores.github.io/rk8s/reference/V1LocalObjectReference.md).

- `read_only`:

  Logical.

- `volume_attributes`:

  Named list of strings.
