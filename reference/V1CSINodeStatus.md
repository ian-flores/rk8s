# V1CSINodeStatus

CSINodeStatus contains health and status information for storage on a
node.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1CSINodeStatus$new(storage_health = NULL)
    x <- V1CSINodeStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `storage_health`:

  List of
  [V1StorageHealth](https://ian-flores.github.io/rk8s/reference/V1StorageHealth.md).
