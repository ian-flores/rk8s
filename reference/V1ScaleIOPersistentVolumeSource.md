# V1ScaleIOPersistentVolumeSource

ScaleIOPersistentVolumeSource represents a persistent ScaleIO volume

## Constructor


    V1ScaleIOPersistentVolumeSource$new(fs_type = NULL, gateway = NULL,
      protection_domain = NULL, read_only = NULL, secret_ref = NULL,
      ssl_enabled = NULL, storage_mode = NULL, storage_pool = NULL,
      system = NULL, volume_name = NULL)
    x <- V1ScaleIOPersistentVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `fs_type`:

  String.

- `gateway`:

  String. Required.

- `protection_domain`:

  String.

- `read_only`:

  Logical.

- `secret_ref`:

  [V1SecretReference](https://ian-flores.github.io/rk8s/reference/V1SecretReference.md).
  Required.

- `ssl_enabled`:

  Logical.

- `storage_mode`:

  String.

- `storage_pool`:

  String.

- `system`:

  String. Required.

- `volume_name`:

  String.
