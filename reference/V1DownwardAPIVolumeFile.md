# V1DownwardAPIVolumeFile

DownwardAPIVolumeFile represents information to create the file
containing the pod field

## Constructor


    V1DownwardAPIVolumeFile$new(field_ref = NULL, mode = NULL, path = NULL,
      resource_field_ref = NULL, user = NULL)
    x <- V1DownwardAPIVolumeFile$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `field_ref`:

  [V1ObjectFieldSelector](https://ian-flores.github.io/rk8s/reference/V1ObjectFieldSelector.md).

- `mode`:

  Integer.

- `path`:

  String. Required.

- `resource_field_ref`:

  [V1ResourceFieldSelector](https://ian-flores.github.io/rk8s/reference/V1ResourceFieldSelector.md).

- `user`:

  Integer.
