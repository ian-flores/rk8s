# V1PersistentVolumeClaimSpec

PersistentVolumeClaimSpec describes the common attributes of storage
devices and allows a Source for provider-specific attributes

## Constructor


    V1PersistentVolumeClaimSpec$new(access_modes = NULL, data_source = NULL,
      data_source_ref = NULL, resources = NULL, selector = NULL,
      storage_class_name = NULL, volume_attributes_class_name = NULL,
      volume_mode = NULL, volume_name = NULL)
    x <- V1PersistentVolumeClaimSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `access_modes`:

  List of strings.

- `data_source`:

  [V1TypedLocalObjectReference](https://ian-flores.github.io/rk8s/reference/V1TypedLocalObjectReference.md).

- `data_source_ref`:

  [V1TypedObjectReference](https://ian-flores.github.io/rk8s/reference/V1TypedObjectReference.md).

- `resources`:

  [V1VolumeResourceRequirements](https://ian-flores.github.io/rk8s/reference/V1VolumeResourceRequirements.md).

- `selector`:

  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).

- `storage_class_name`:

  String.

- `volume_attributes_class_name`:

  String.

- `volume_mode`:

  String.

- `volume_name`:

  String.
