# V1PersistentVolumeClaimStatus

PersistentVolumeClaimStatus is the current status of a persistent volume
claim.

## Constructor


    V1PersistentVolumeClaimStatus$new(access_modes = NULL,
      allocated_resource_statuses = NULL, allocated_resources = NULL,
      capacity = NULL, conditions = NULL,
      current_volume_attributes_class_name = NULL, health_status = NULL,
      modify_volume_status = NULL, phase = NULL)
    x <- V1PersistentVolumeClaimStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `access_modes`:

  List of strings.

- `allocated_resource_statuses`:

  Named list of strings.

- `allocated_resources`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `capacity`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `conditions`:

  List of
  [V1PersistentVolumeClaimCondition](https://ian-flores.github.io/rk8s/reference/V1PersistentVolumeClaimCondition.md).

- `current_volume_attributes_class_name`:

  String.

- `health_status`:

  [V1VolumeHealthStatus](https://ian-flores.github.io/rk8s/reference/V1VolumeHealthStatus.md).

- `modify_volume_status`:

  [V1ModifyVolumeStatus](https://ian-flores.github.io/rk8s/reference/V1ModifyVolumeStatus.md).

- `phase`:

  String.
