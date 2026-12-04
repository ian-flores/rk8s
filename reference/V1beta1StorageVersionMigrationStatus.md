# V1beta1StorageVersionMigrationStatus

Status of the storage version migration.

## Details

Added in Kubernetes 1.35; clusters on older releases don't serve it.

## Constructor


    V1beta1StorageVersionMigrationStatus$new(conditions = NULL,
      resource_version = NULL)
    x <- V1beta1StorageVersionMigrationStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `conditions`:

  List of
  [V1Condition](https://ian-flores.github.io/rk8s/reference/V1Condition.md).

- `resource_version`:

  String.
