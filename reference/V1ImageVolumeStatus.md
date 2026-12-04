# V1ImageVolumeStatus

ImageVolumeStatus represents the image-based volume status.

## Details

Added in Kubernetes 1.36; clusters on older releases don't serve it.

## Constructor


    V1ImageVolumeStatus$new(image_ref = NULL)
    x <- V1ImageVolumeStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `image_ref`:

  String. Required.
