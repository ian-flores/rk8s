# V1PersistentVolumeClaimTemplate

PersistentVolumeClaimTemplate is used to produce PersistentVolumeClaim
objects as part of an EphemeralVolumeSource.

## Constructor


    V1PersistentVolumeClaimTemplate$new(metadata = NULL, spec = NULL)
    x <- V1PersistentVolumeClaimTemplate$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `spec`:

  [V1PersistentVolumeClaimSpec](https://ian-flores.github.io/rk8s/reference/V1PersistentVolumeClaimSpec.md).
  Required.
