# V1StorageOSVolumeSource

Represents a StorageOS persistent volume resource.

## Constructor


    V1StorageOSVolumeSource$new(fs_type = NULL, read_only = NULL,
      secret_ref = NULL, volume_name = NULL, volume_namespace = NULL)
    x <- V1StorageOSVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `fs_type`:

  String.

- `read_only`:

  Logical.

- `secret_ref`:

  [V1LocalObjectReference](https://ian-flores.github.io/rk8s/reference/V1LocalObjectReference.md).

- `volume_name`:

  String.

- `volume_namespace`:

  String.
