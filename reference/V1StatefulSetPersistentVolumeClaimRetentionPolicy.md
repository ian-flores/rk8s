# V1StatefulSetPersistentVolumeClaimRetentionPolicy

StatefulSetPersistentVolumeClaimRetentionPolicy describes the policy
used for PVCs created from the StatefulSet VolumeClaimTemplates.

## Constructor


    V1StatefulSetPersistentVolumeClaimRetentionPolicy$new(when_deleted = NULL,
      when_scaled = NULL)
    x <- V1StatefulSetPersistentVolumeClaimRetentionPolicy$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `when_deleted`:

  String.

- `when_scaled`:

  String.
