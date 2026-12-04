# V1FlexPersistentVolumeSource

FlexPersistentVolumeSource represents a generic persistent volume
resource that is provisioned/attached using an exec based plugin.

## Constructor


    V1FlexPersistentVolumeSource$new(driver = NULL, fs_type = NULL,
      options = NULL, read_only = NULL, secret_ref = NULL)
    x <- V1FlexPersistentVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `driver`:

  String. Required.

- `fs_type`:

  String.

- `options`:

  Named list of strings.

- `read_only`:

  Logical.

- `secret_ref`:

  [V1SecretReference](https://ian-flores.github.io/rk8s/reference/V1SecretReference.md).
