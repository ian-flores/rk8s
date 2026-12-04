# V1ISCSIPersistentVolumeSource

ISCSIPersistentVolumeSource represents an ISCSI disk. ISCSI volumes can
only be mounted as read/write once. ISCSI volumes support ownership
management and SELinux relabeling.

## Constructor


    V1ISCSIPersistentVolumeSource$new(chap_auth_discovery = NULL,
      chap_auth_session = NULL, fs_type = NULL, initiator_name = NULL,
      iqn = NULL, iscsi_interface = NULL, lun = NULL, portals = NULL,
      read_only = NULL, secret_ref = NULL, target_portal = NULL)
    x <- V1ISCSIPersistentVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `chap_auth_discovery`:

  Logical.

- `chap_auth_session`:

  Logical.

- `fs_type`:

  String.

- `initiator_name`:

  String.

- `iqn`:

  String. Required.

- `iscsi_interface`:

  String.

- `lun`:

  Integer. Required.

- `portals`:

  List of strings.

- `read_only`:

  Logical.

- `secret_ref`:

  [V1SecretReference](https://ian-flores.github.io/rk8s/reference/V1SecretReference.md).

- `target_portal`:

  String. Required.
