# V1alpha1EvictionStatus

EvictionStatus represents the last observed status of the eviction
request.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha1EvictionStatus$new(conditions = NULL,
      observed_generation = NULL, requesters = NULL, responders = NULL,
      target_responders = NULL)
    x <- V1alpha1EvictionStatus$from_list(list(...))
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

- `requesters`:

  List of
  [V1alpha1Requester](https://ian-flores.github.io/rk8s/reference/V1alpha1Requester.md).

- `responders`:

  List of
  [V1alpha1ResponderStatus](https://ian-flores.github.io/rk8s/reference/V1alpha1ResponderStatus.md).

- `target_responders`:

  List of
  [V1alpha1TargetResponder](https://ian-flores.github.io/rk8s/reference/V1alpha1TargetResponder.md).
