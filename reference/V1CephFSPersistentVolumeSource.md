# V1CephFSPersistentVolumeSource

Represents a Ceph Filesystem mount that lasts the lifetime of a pod
Cephfs volumes do not support ownership management or SELinux
relabeling.

## Constructor


    V1CephFSPersistentVolumeSource$new(monitors = NULL, path = NULL,
      read_only = NULL, secret_file = NULL, secret_ref = NULL, user = NULL)
    x <- V1CephFSPersistentVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `monitors`:

  List of strings. Required.

- `path`:

  String.

- `read_only`:

  Logical.

- `secret_file`:

  String.

- `secret_ref`:

  [V1SecretReference](https://ian-flores.github.io/rk8s/reference/V1SecretReference.md).

- `user`:

  String.
