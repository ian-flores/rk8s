# V1StorageVersionMigration

StorageVersionMigration represents a migration of stored data to the
latest storage version.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1StorageVersionMigration$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL, status = NULL)
    x <- V1StorageVersionMigration$from_list(list(...))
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

  [V1StorageVersionMigrationSpec](https://ian-flores.github.io/rk8s/reference/V1StorageVersionMigrationSpec.md).

- `status`:

  [V1StorageVersionMigrationStatus](https://ian-flores.github.io/rk8s/reference/V1StorageVersionMigrationStatus.md).
