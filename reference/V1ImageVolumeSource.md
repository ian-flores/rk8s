# V1ImageVolumeSource

ImageVolumeSource represents a image volume resource.

## Details

Added in Kubernetes 1.31; clusters on older releases don't serve it.

## Constructor


    V1ImageVolumeSource$new(pull_policy = NULL, reference = NULL)
    x <- V1ImageVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `pull_policy`:

  String.

- `reference`:

  String.
