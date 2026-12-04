# V1beta1StorageVersionMigrationSpec

Spec of the storage version migration.

## Details

Added in Kubernetes 1.35; clusters on older releases don't serve it.

## Constructor


    V1beta1StorageVersionMigrationSpec$new(resource = NULL)
    x <- V1beta1StorageVersionMigrationSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `resource`:

  [V1GroupResource](https://ian-flores.github.io/rk8s/reference/V1GroupResource.md).
  Required.
