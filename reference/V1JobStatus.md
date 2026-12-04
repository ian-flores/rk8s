# V1JobStatus

JobStatus represents the current state of a Job.

## Constructor


    V1JobStatus$new(active = NULL, completed_indexes = NULL,
      completion_time = NULL, conditions = NULL, failed = NULL,
      failed_indexes = NULL, ready = NULL, start_time = NULL,
      succeeded = NULL, terminating = NULL,
      uncounted_terminated_pods = NULL)
    x <- V1JobStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `active`:

  Integer.

- `completed_indexes`:

  String.

- `completion_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `conditions`:

  List of
  [V1JobCondition](https://ian-flores.github.io/rk8s/reference/V1JobCondition.md).

- `failed`:

  Integer.

- `failed_indexes`:

  String.

- `ready`:

  Integer.

- `start_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `succeeded`:

  Integer.

- `terminating`:

  Integer.

- `uncounted_terminated_pods`:

  [V1UncountedTerminatedPods](https://ian-flores.github.io/rk8s/reference/V1UncountedTerminatedPods.md).
