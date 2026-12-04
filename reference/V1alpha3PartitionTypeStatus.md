# V1alpha3PartitionTypeStatus

PartitionTypeStatus reports allocatability for a single partition type,
identified by the value of a grouping attribute.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3PartitionTypeStatus$new(allocatable = NULL, attribute = NULL,
      total = NULL, type = NULL)
    x <- V1alpha3PartitionTypeStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `allocatable`:

  Integer. Required.

- `attribute`:

  String. Required.

- `total`:

  Integer. Required.

- `type`:

  String. Required.
