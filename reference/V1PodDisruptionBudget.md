# V1PodDisruptionBudget

PodDisruptionBudget is an object to define the max disruption that can
be caused to a collection of pods

## Constructor


    V1PodDisruptionBudget$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL, status = NULL)
    x <- V1PodDisruptionBudget$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `spec`:

  [V1PodDisruptionBudgetSpec](https://ian-flores.github.io/rk8s/reference/V1PodDisruptionBudgetSpec.md).

- `status`:

  [V1PodDisruptionBudgetStatus](https://ian-flores.github.io/rk8s/reference/V1PodDisruptionBudgetStatus.md).
