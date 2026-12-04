# V1ResourceStatus

ResourceStatus represents the status of a single resource allocated to a
Pod.

## Details

Added in Kubernetes 1.31; clusters on older releases don't serve it.

## Constructor


    V1ResourceStatus$new(name = NULL, resources = NULL)
    x <- V1ResourceStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `name`:

  String. Required.

- `resources`:

  List of
  [V1ResourceHealth](https://ian-flores.github.io/rk8s/reference/V1ResourceHealth.md).
