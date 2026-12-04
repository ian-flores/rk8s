# V2HorizontalPodAutoscalerStatus

HorizontalPodAutoscalerStatus describes the current status of a
horizontal pod autoscaler.

## Constructor


    V2HorizontalPodAutoscalerStatus$new(conditions = NULL,
      current_metrics = NULL, current_replicas = NULL,
      desired_replicas = NULL, last_scale_time = NULL,
      observed_generation = NULL)
    x <- V2HorizontalPodAutoscalerStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `conditions`:

  List of
  [V2HorizontalPodAutoscalerCondition](https://ian-flores.github.io/rk8s/reference/V2HorizontalPodAutoscalerCondition.md).

- `current_metrics`:

  List of
  [V2MetricStatus](https://ian-flores.github.io/rk8s/reference/V2MetricStatus.md).

- `current_replicas`:

  Integer.

- `desired_replicas`:

  Integer. Required.

- `last_scale_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `observed_generation`:

  Integer.
