# V1EphemeralVolumeSource

Represents an ephemeral volume that is handled by a normal storage
driver.

## Constructor


    V1EphemeralVolumeSource$new(volume_claim_template = NULL)
    x <- V1EphemeralVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `volume_claim_template`:

  [V1PersistentVolumeClaimTemplate](https://ian-flores.github.io/rk8s/reference/V1PersistentVolumeClaimTemplate.md).
