# V1alpha1StorageVersionStatus

API server instances report the versions they can decode and the version
they encode objects to when persisting objects in the backend.

## Constructor


    V1alpha1StorageVersionStatus$new(common_encoding_version = NULL,
      conditions = NULL, storage_versions = NULL)
    x <- V1alpha1StorageVersionStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `common_encoding_version`:

  String.

- `conditions`:

  List of
  [V1alpha1StorageVersionCondition](https://ian-flores.github.io/rk8s/reference/V1alpha1StorageVersionCondition.md).

- `storage_versions`:

  List of
  [V1alpha1ServerStorageVersion](https://ian-flores.github.io/rk8s/reference/V1alpha1ServerStorageVersion.md).
