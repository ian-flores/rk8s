# V1CSIPersistentVolumeSource

Represents storage that is managed by an external CSI volume driver

## Constructor


    V1CSIPersistentVolumeSource$new(controller_expand_secret_ref = NULL,
      controller_publish_secret_ref = NULL, driver = NULL, fs_type = NULL,
      node_expand_secret_ref = NULL, node_publish_secret_ref = NULL,
      node_stage_secret_ref = NULL, read_only = NULL,
      volume_attributes = NULL, volume_handle = NULL)
    x <- V1CSIPersistentVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `controller_expand_secret_ref`:

  [V1SecretReference](https://ian-flores.github.io/rk8s/reference/V1SecretReference.md).

- `controller_publish_secret_ref`:

  [V1SecretReference](https://ian-flores.github.io/rk8s/reference/V1SecretReference.md).

- `driver`:

  String. Required.

- `fs_type`:

  String.

- `node_expand_secret_ref`:

  [V1SecretReference](https://ian-flores.github.io/rk8s/reference/V1SecretReference.md).

- `node_publish_secret_ref`:

  [V1SecretReference](https://ian-flores.github.io/rk8s/reference/V1SecretReference.md).

- `node_stage_secret_ref`:

  [V1SecretReference](https://ian-flores.github.io/rk8s/reference/V1SecretReference.md).

- `read_only`:

  Logical.

- `volume_attributes`:

  Named list of strings.

- `volume_handle`:

  String. Required.
