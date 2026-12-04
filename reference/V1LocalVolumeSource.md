# V1LocalVolumeSource

Local represents directly-attached storage with node affinity

## Constructor


    V1LocalVolumeSource$new(fs_type = NULL, path = NULL)
    x <- V1LocalVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `fs_type`:

  String.

- `path`:

  String. Required.
