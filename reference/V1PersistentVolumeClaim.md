# V1PersistentVolumeClaim

PersistentVolumeClaim is a user's request for and claim to a persistent
volume

## Constructor


    V1PersistentVolumeClaim$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL, status = NULL)
    x <- V1PersistentVolumeClaim$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `spec`:

  [V1PersistentVolumeClaimSpec](https://ian-flores.github.io/rk8s/reference/V1PersistentVolumeClaimSpec.md).

- `status`:

  [V1PersistentVolumeClaimStatus](https://ian-flores.github.io/rk8s/reference/V1PersistentVolumeClaimStatus.md).
