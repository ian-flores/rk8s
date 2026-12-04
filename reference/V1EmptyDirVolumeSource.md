# V1EmptyDirVolumeSource

Represents an empty directory for a pod. Empty directory volumes support
ownership management and SELinux relabeling.

## Constructor


    V1EmptyDirVolumeSource$new(medium = NULL, mode = NULL,
      size_limit = NULL)
    x <- V1EmptyDirVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `medium`:

  String.

- `mode`:

  Integer.

- `size_limit`:

  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).
