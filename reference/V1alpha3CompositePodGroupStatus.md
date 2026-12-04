# V1alpha3CompositePodGroupStatus

CompositePodGroupStatus represents information about the status of a
composite pod group.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3CompositePodGroupStatus$new(conditions = NULL)
    x <- V1alpha3CompositePodGroupStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `conditions`:

  List of
  [V1Condition](https://ian-flores.github.io/rk8s/reference/V1Condition.md).
