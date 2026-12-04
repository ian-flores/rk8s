# V1NFSVolumeSource

Represents an NFS mount that lasts the lifetime of a pod. NFS volumes do
not support ownership management or SELinux relabeling.

## Constructor


    V1NFSVolumeSource$new(path = NULL, read_only = NULL, server = NULL)
    x <- V1NFSVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `path`:

  String. Required.

- `read_only`:

  Logical.

- `server`:

  String. Required.
