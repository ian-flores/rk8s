# V1RBDVolumeSource

Represents a Rados Block Device mount that lasts the lifetime of a pod.
RBD volumes support ownership management and SELinux relabeling.

## Constructor


    V1RBDVolumeSource$new(fs_type = NULL, image = NULL, keyring = NULL,
      monitors = NULL, pool = NULL, read_only = NULL, secret_ref = NULL,
      user = NULL)
    x <- V1RBDVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `fs_type`:

  String.

- `image`:

  String. Required.

- `keyring`:

  String.

- `monitors`:

  List of strings. Required.

- `pool`:

  String.

- `read_only`:

  Logical.

- `secret_ref`:

  [V1LocalObjectReference](https://ian-flores.github.io/rk8s/reference/V1LocalObjectReference.md).

- `user`:

  String.
