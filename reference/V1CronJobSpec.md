# V1CronJobSpec

CronJobSpec describes how the job execution will look like and when it
will actually run.

## Constructor


    V1CronJobSpec$new(concurrency_policy = NULL,
      failed_jobs_history_limit = NULL, job_template = NULL,
      schedule = NULL, starting_deadline_seconds = NULL,
      successful_jobs_history_limit = NULL, suspend = NULL,
      time_zone = NULL)
    x <- V1CronJobSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `concurrency_policy`:

  String.

- `failed_jobs_history_limit`:

  Integer.

- `job_template`:

  [V1JobTemplateSpec](https://ian-flores.github.io/rk8s/reference/V1JobTemplateSpec.md).
  Required.

- `schedule`:

  String. Required.

- `starting_deadline_seconds`:

  Integer.

- `successful_jobs_history_limit`:

  Integer.

- `suspend`:

  Logical.

- `time_zone`:

  String.
