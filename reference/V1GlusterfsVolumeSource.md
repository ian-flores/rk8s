# V1GlusterfsVolumeSource

Represents a Glusterfs mount that lasts the lifetime of a pod. Glusterfs
volumes do not support ownership management or SELinux relabeling.

## Constructor


    V1GlusterfsVolumeSource$new(endpoints = NULL, path = NULL,
      read_only = NULL)
    x <- V1GlusterfsVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `endpoints`:

  String. Required.

- `path`:

  String. Required.

- `read_only`:

  Logical.
