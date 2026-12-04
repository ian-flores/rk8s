# V1GlusterfsPersistentVolumeSource

Represents a Glusterfs mount that lasts the lifetime of a pod. Glusterfs
volumes do not support ownership management or SELinux relabeling.

## Constructor


    V1GlusterfsPersistentVolumeSource$new(endpoints = NULL,
      endpoints_namespace = NULL, path = NULL, read_only = NULL)
    x <- V1GlusterfsPersistentVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `endpoints`:

  String. Required.

- `endpoints_namespace`:

  String.

- `path`:

  String. Required.

- `read_only`:

  Logical.
