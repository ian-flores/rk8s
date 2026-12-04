# V1AzureDiskVolumeSource

AzureDisk represents an Azure Data Disk mount on the host and bind mount
to the pod.

## Constructor


    V1AzureDiskVolumeSource$new(caching_mode = NULL, disk_name = NULL,
      disk_uri = NULL, fs_type = NULL, kind = NULL, read_only = NULL)
    x <- V1AzureDiskVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `caching_mode`:

  String.

- `disk_name`:

  String. Required.

- `disk_uri`:

  String. Required.

- `fs_type`:

  String.

- `kind`:

  String.

- `read_only`:

  Logical.
