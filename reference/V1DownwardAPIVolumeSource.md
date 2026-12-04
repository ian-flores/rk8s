# V1DownwardAPIVolumeSource

DownwardAPIVolumeSource represents a volume containing downward API
info. Downward API volumes support ownership management and SELinux
relabeling.

## Constructor


    V1DownwardAPIVolumeSource$new(default_mode = NULL, default_user = NULL,
      items = NULL)
    x <- V1DownwardAPIVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `default_mode`:

  Integer.

- `default_user`:

  Integer.

- `items`:

  List of
  [V1DownwardAPIVolumeFile](https://ian-flores.github.io/rk8s/reference/V1DownwardAPIVolumeFile.md).
