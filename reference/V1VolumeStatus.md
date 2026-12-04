# V1VolumeStatus

VolumeStatus represents the status of a mounted volume. At most one of
its members must be specified.

## Details

Added in Kubernetes 1.36; clusters on older releases don't serve it.

## Constructor


    V1VolumeStatus$new(image = NULL)
    x <- V1VolumeStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `image`:

  [V1ImageVolumeStatus](https://ian-flores.github.io/rk8s/reference/V1ImageVolumeStatus.md).
