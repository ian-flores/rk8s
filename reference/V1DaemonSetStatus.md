# V1DaemonSetStatus

DaemonSetStatus represents the current status of a daemon set.

## Constructor


    V1DaemonSetStatus$new(collision_count = NULL, conditions = NULL,
      current_number_scheduled = NULL, desired_number_scheduled = NULL,
      number_available = NULL, number_misscheduled = NULL,
      number_ready = NULL, number_unavailable = NULL,
      observed_generation = NULL, updated_number_scheduled = NULL)
    x <- V1DaemonSetStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `collision_count`:

  Integer.

- `conditions`:

  List of
  [V1DaemonSetCondition](https://ian-flores.github.io/rk8s/reference/V1DaemonSetCondition.md).

- `current_number_scheduled`:

  Integer. Required.

- `desired_number_scheduled`:

  Integer. Required.

- `number_available`:

  Integer.

- `number_misscheduled`:

  Integer. Required.

- `number_ready`:

  Integer. Required.

- `number_unavailable`:

  Integer.

- `observed_generation`:

  Integer.

- `updated_number_scheduled`:

  Integer.
