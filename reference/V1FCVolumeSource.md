# V1FCVolumeSource

Represents a Fibre Channel volume. Fibre Channel volumes can only be
mounted as read/write once. Fibre Channel volumes support ownership
management and SELinux relabeling.

## Constructor


    V1FCVolumeSource$new(fs_type = NULL, lun = NULL, read_only = NULL,
      target_ww_ns = NULL, wwids = NULL)
    x <- V1FCVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `fs_type`:

  String.

- `lun`:

  Integer.

- `read_only`:

  Logical.

- `target_ww_ns`:

  List of strings.

- `wwids`:

  List of strings.
