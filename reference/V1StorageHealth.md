# V1StorageHealth

StorageHealth contains storage backend health reported by a CSI driver
on a node.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1StorageHealth$new(health_conditions = NULL, name = NULL)
    x <- V1StorageHealth$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `health_conditions`:

  List of
  [V1StorageHealthCondition](https://ian-flores.github.io/rk8s/reference/V1StorageHealthCondition.md).

- `name`:

  String. Required.
