# V1HorizontalPodAutoscalerSpec

specification of a horizontal pod autoscaler.

## Constructor


    V1HorizontalPodAutoscalerSpec$new(max_replicas = NULL,
      min_replicas = NULL, scale_target_ref = NULL,
      target_cpu_utilization_percentage = NULL)
    x <- V1HorizontalPodAutoscalerSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `max_replicas`:

  Integer. Required.

- `min_replicas`:

  Integer.

- `scale_target_ref`:

  [V1CrossVersionObjectReference](https://ian-flores.github.io/rk8s/reference/V1CrossVersionObjectReference.md).
  Required.

- `target_cpu_utilization_percentage`:

  Integer.
