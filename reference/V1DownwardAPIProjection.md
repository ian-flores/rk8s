# V1DownwardAPIProjection

Represents downward API info for projecting into a projected volume.
Note that this is identical to a downwardAPI volume source without the
default mode.

## Constructor


    V1DownwardAPIProjection$new(items = NULL)
    x <- V1DownwardAPIProjection$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `items`:

  List of
  [V1DownwardAPIVolumeFile](https://ian-flores.github.io/rk8s/reference/V1DownwardAPIVolumeFile.md).
