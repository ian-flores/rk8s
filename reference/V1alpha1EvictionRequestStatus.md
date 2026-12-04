# V1alpha1EvictionRequestStatus

EvictionRequestStatus represents the last observed status of the
eviction request.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha1EvictionRequestStatus$new(conditions = NULL,
      observed_generation = NULL)
    x <- V1alpha1EvictionRequestStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `conditions`:

  List of
  [V1Condition](https://ian-flores.github.io/rk8s/reference/V1Condition.md).

- `observed_generation`:

  Integer.
