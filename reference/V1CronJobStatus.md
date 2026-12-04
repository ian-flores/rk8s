# V1CronJobStatus

CronJobStatus represents the current state of a cron job.

## Constructor


    V1CronJobStatus$new(active = NULL, last_schedule_time = NULL,
      last_successful_time = NULL)
    x <- V1CronJobStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `active`:

  List of
  [V1ObjectReference](https://ian-flores.github.io/rk8s/reference/V1ObjectReference.md).

- `last_schedule_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `last_successful_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).
