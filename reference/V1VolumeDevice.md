# V1VolumeDevice

volumeDevice describes a mapping of a raw block device within a
container.

## Constructor


    V1VolumeDevice$new(device_path = NULL, name = NULL)
    x <- V1VolumeDevice$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `device_path`:

  String. Required.

- `name`:

  String. Required.
