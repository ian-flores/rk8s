# V1HorizontalPodAutoscalerStatus

current status of a horizontal pod autoscaler

## Constructor


    V1HorizontalPodAutoscalerStatus$new(current_cpu_utilization_percentage = NULL,
      current_replicas = NULL, desired_replicas = NULL,
      last_scale_time = NULL, observed_generation = NULL)
    x <- V1HorizontalPodAutoscalerStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `current_cpu_utilization_percentage`:

  Integer.

- `current_replicas`:

  Integer. Required.

- `desired_replicas`:

  Integer. Required.

- `last_scale_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `observed_generation`:

  Integer.
