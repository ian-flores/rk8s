# V1PortworxVolumeSource

PortworxVolumeSource represents a Portworx volume resource.

## Constructor


    V1PortworxVolumeSource$new(fs_type = NULL, read_only = NULL,
      volume_id = NULL)
    x <- V1PortworxVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `fs_type`:

  String.

- `read_only`:

  Logical.

- `volume_id`:

  String. Required.
