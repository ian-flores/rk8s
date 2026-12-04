# V1ConfigMapVolumeSource

Adapts a ConfigMap into a volume.

## Details

The contents of the target ConfigMap's Data field will be presented in a
volume as files using the keys in the Data field as the file names,
unless the items element is populated with specific mappings of keys to
paths. ConfigMap volumes support ownership management and SELinux
relabeling.

## Constructor


    V1ConfigMapVolumeSource$new(default_mode = NULL, default_user = NULL,
      items = NULL, name = NULL, optional = NULL)
    x <- V1ConfigMapVolumeSource$from_list(list(...))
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

- `name`:

  String.

- `optional`:

  Logical.
