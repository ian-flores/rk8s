# V1StatefulSetSpec

A StatefulSetSpec is the specification of a StatefulSet.

## Constructor


    V1StatefulSetSpec$new(min_ready_seconds = NULL, ordinals = NULL,
      persistent_volume_claim_retention_policy = NULL,
      pod_management_policy = NULL, replicas = NULL,
      revision_history_limit = NULL, selector = NULL, service_name = NULL,
      template = NULL, update_strategy = NULL,
      volume_claim_templates = NULL)
    x <- V1StatefulSetSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `min_ready_seconds`:

  Integer.

- `ordinals`:

  [V1StatefulSetOrdinals](https://ian-flores.github.io/rk8s/reference/V1StatefulSetOrdinals.md).

- `persistent_volume_claim_retention_policy`:

  [V1StatefulSetPersistentVolumeClaimRetentionPolicy](https://ian-flores.github.io/rk8s/reference/V1StatefulSetPersistentVolumeClaimRetentionPolicy.md).

- `pod_management_policy`:

  String.

- `replicas`:

  Integer.

- `revision_history_limit`:

  Integer.

- `selector`:

  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).
  Required.

- `service_name`:

  String.

- `template`:

  [V1PodTemplateSpec](https://ian-flores.github.io/rk8s/reference/V1PodTemplateSpec.md).
  Required.

- `update_strategy`:

  [V1StatefulSetUpdateStrategy](https://ian-flores.github.io/rk8s/reference/V1StatefulSetUpdateStrategy.md).

- `volume_claim_templates`:

  List of
  [V1PersistentVolumeClaim](https://ian-flores.github.io/rk8s/reference/V1PersistentVolumeClaim.md).
