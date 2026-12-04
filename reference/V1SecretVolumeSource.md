# V1SecretVolumeSource

Adapts a Secret into a volume.

## Details

The contents of the target Secret's Data field will be presented in a
volume as files using the keys in the Data field as the file names.
Secret volumes support ownership management and SELinux relabeling.

## Constructor


    V1SecretVolumeSource$new(default_mode = NULL, default_user = NULL,
      items = NULL, optional = NULL, secret_name = NULL)
    x <- V1SecretVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `default_mode`:

  Integer.

- `default_user`:

  Integer.

- `items`:

  List of
  [V1KeyToPath](https://ian-flores.github.io/rk8s/reference/V1KeyToPath.md).

- `optional`:

  Logical.

- `secret_name`:

  String.
