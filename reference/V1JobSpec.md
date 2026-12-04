# V1JobSpec

JobSpec describes how the job execution will look like.

## Constructor


    V1JobSpec$new(active_deadline_seconds = NULL, backoff_limit = NULL,
      backoff_limit_per_index = NULL, completion_mode = NULL,
      completions = NULL, managed_by = NULL, manual_selector = NULL,
      max_failed_indexes = NULL, parallelism = NULL,
      pod_failure_policy = NULL, pod_replacement_policy = NULL,
      scheduling = NULL, selector = NULL, success_policy = NULL,
      suspend = NULL, template = NULL, ttl_seconds_after_finished = NULL)
    x <- V1JobSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `active_deadline_seconds`:

  Integer.

- `backoff_limit`:

  Integer.

- `backoff_limit_per_index`:

  Integer.

- `completion_mode`:

  String.

- `completions`:

  Integer.

- `managed_by`:

  String.

- `manual_selector`:

  Logical.

- `max_failed_indexes`:

  Integer.

- `parallelism`:

  Integer.

- `pod_failure_policy`:

  [V1PodFailurePolicy](https://ian-flores.github.io/rk8s/reference/V1PodFailurePolicy.md).

- `pod_replacement_policy`:

  String.

- `scheduling`:

  [V1JobSchedulingConfiguration](https://ian-flores.github.io/rk8s/reference/V1JobSchedulingConfiguration.md).

- `selector`:

  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).

- `success_policy`:

  [V1SuccessPolicy](https://ian-flores.github.io/rk8s/reference/V1SuccessPolicy.md).

- `suspend`:

  Logical.

- `template`:

  [V1PodTemplateSpec](https://ian-flores.github.io/rk8s/reference/V1PodTemplateSpec.md).
  Required.

- `ttl_seconds_after_finished`:

  Integer.
