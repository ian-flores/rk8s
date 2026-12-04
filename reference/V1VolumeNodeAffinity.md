# V1VolumeNodeAffinity

VolumeNodeAffinity defines constraints that limit what nodes this volume
can be accessed from.

## Constructor


    V1VolumeNodeAffinity$new(required = NULL)
    x <- V1VolumeNodeAffinity$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `required`:

  [V1NodeSelector](https://ian-flores.github.io/rk8s/reference/V1NodeSelector.md).
