# V1ProjectedVolumeSource

Represents a projected volume source

## Constructor


    V1ProjectedVolumeSource$new(default_mode = NULL, default_user = NULL,
      sources = NULL)
    x <- V1ProjectedVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `default_mode`:

  Integer.

- `default_user`:

  Integer.

- `sources`:

  List of
  [V1VolumeProjection](https://ian-flores.github.io/rk8s/reference/V1VolumeProjection.md).
