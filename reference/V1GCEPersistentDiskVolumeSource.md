# V1GCEPersistentDiskVolumeSource

Represents a Persistent Disk resource in Google Compute Engine.

## Details

A GCE PD must exist before mounting to a container. The disk must also
be in the same GCE project and zone as the kubelet. A GCE PD can only be
mounted as read/write once or read-only many times. GCE PDs support
ownership management and SELinux relabeling.

## Constructor


    V1GCEPersistentDiskVolumeSource$new(fs_type = NULL, partition = NULL,
      pd_name = NULL, read_only = NULL)
    x <- V1GCEPersistentDiskVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `fs_type`:

  String.

- `partition`:

  Integer.

- `pd_name`:

  String. Required.

- `read_only`:

  Logical.
