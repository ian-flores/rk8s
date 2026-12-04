# V2HorizontalPodAutoscalerSpec

HorizontalPodAutoscalerSpec describes the desired functionality of the
HorizontalPodAutoscaler.

## Constructor


    V2HorizontalPodAutoscalerSpec$new(behavior = NULL, max_replicas = NULL,
      metrics = NULL, min_replicas = NULL, scale_target_ref = NULL)
    x <- V2HorizontalPodAutoscalerSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `behavior`:

  [V2HorizontalPodAutoscalerBehavior](https://ian-flores.github.io/rk8s/reference/V2HorizontalPodAutoscalerBehavior.md).

- `max_replicas`:

  Integer. Required.

- `metrics`:

  List of
  [V2MetricSpec](https://ian-flores.github.io/rk8s/reference/V2MetricSpec.md).

- `min_replicas`:

  Integer.

- `scale_target_ref`:

  [V2CrossVersionObjectReference](https://ian-flores.github.io/rk8s/reference/V2CrossVersionObjectReference.md).
  Required.
