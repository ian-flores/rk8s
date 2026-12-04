# V1PodDisruptionBudgetStatus

PodDisruptionBudgetStatus represents information about the status of a
PodDisruptionBudget. Status may trail the actual state of a system.

## Constructor


    V1PodDisruptionBudgetStatus$new(conditions = NULL,
      current_healthy = NULL, desired_healthy = NULL, disrupted_pods = NULL,
      disruptions_allowed = NULL, expected_pods = NULL,
      observed_generation = NULL)
    x <- V1PodDisruptionBudgetStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `conditions`:

  List of
  [V1Condition](https://ian-flores.github.io/rk8s/reference/V1Condition.md).

- `current_healthy`:

  Integer.

- `desired_healthy`:

  Integer.

- `disrupted_pods`:

  Named list of
  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `disruptions_allowed`:

  Integer.

- `expected_pods`:

  Integer.

- `observed_generation`:

  Integer.
