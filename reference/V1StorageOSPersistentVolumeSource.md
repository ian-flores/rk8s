# V1StorageOSPersistentVolumeSource

Represents a StorageOS persistent volume resource.

## Constructor


    V1StorageOSPersistentVolumeSource$new(fs_type = NULL, read_only = NULL,
      secret_ref = NULL, volume_name = NULL, volume_namespace = NULL)
    x <- V1StorageOSPersistentVolumeSource$from_list(list(...))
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

  [V1ObjectReference](https://ian-flores.github.io/rk8s/reference/V1ObjectReference.md).

- `volume_name`:

  String.

- `volume_namespace`:

  String.
