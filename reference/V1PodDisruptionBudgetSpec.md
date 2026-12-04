# V1PodDisruptionBudgetSpec

PodDisruptionBudgetSpec is a description of a PodDisruptionBudget.

## Constructor


    V1PodDisruptionBudgetSpec$new(max_unavailable = NULL,
      min_available = NULL, selector = NULL,
      unhealthy_pod_eviction_policy = NULL)
    x <- V1PodDisruptionBudgetSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `max_unavailable`:

  [IntOrString](https://ian-flores.github.io/rk8s/reference/IntOrString.md).

- `min_available`:

  [IntOrString](https://ian-flores.github.io/rk8s/reference/IntOrString.md).

- `selector`:

  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).

- `unhealthy_pod_eviction_policy`:

  String.
