# V1StorageVersionMigrationList

StorageVersionMigrationList is a collection of storage version
migrations.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1StorageVersionMigrationList$new(api_version = NULL, items = NULL,
      kind = NULL, metadata = NULL)
    x <- V1StorageVersionMigrationList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1StorageVersionMigration](https://ian-flores.github.io/rk8s/reference/V1StorageVersionMigration.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
