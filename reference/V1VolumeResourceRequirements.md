# V1VolumeResourceRequirements

VolumeResourceRequirements describes the storage resource requirements
for a volume.

## Details

Added in Kubernetes 1.29; clusters on older releases don't serve it.

## Constructor


    V1VolumeResourceRequirements$new(limits = NULL, requests = NULL)
    x <- V1VolumeResourceRequirements$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `limits`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `requests`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).
