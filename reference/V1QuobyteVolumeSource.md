# V1QuobyteVolumeSource

Represents a Quobyte mount that lasts the lifetime of a pod. Quobyte
volumes do not support ownership management or SELinux relabeling.

## Constructor


    V1QuobyteVolumeSource$new(group = NULL, read_only = NULL,
      registry = NULL, tenant = NULL, user = NULL, volume = NULL)
    x <- V1QuobyteVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `group`:

  String.

- `read_only`:

  Logical.

- `registry`:

  String. Required.

- `tenant`:

  String.

- `user`:

  String.

- `volume`:

  String. Required.
