# V1VolumeMountStatus

VolumeMountStatus shows status of volume mounts.

## Details

Added in Kubernetes 1.30; clusters on older releases don't serve it.

## Constructor


    V1VolumeMountStatus$new(mount_path = NULL, name = NULL,
      read_only = NULL, recursive_read_only = NULL, volume_status = NULL)
    x <- V1VolumeMountStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `mount_path`:

  String. Required.

- `name`:

  String. Required.

- `read_only`:

  Logical.

- `recursive_read_only`:

  String.

- `volume_status`:

  [V1VolumeStatus](https://ian-flores.github.io/rk8s/reference/V1VolumeStatus.md).
