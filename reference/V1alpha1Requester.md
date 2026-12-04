# V1alpha1Requester

Requester allows you to identify the entity, that requested the eviction
of the target.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha1Requester$new(intent = NULL, name = NULL)
    x <- V1alpha1Requester$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `intent`:

  String. Required.

- `name`:

  String. Required.
