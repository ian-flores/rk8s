# V2HorizontalPodAutoscalerBehavior

HorizontalPodAutoscalerBehavior configures the scaling behavior of the
target in both Up and Down directions (scaleUp and scaleDown fields
respectively).

## Constructor


    V2HorizontalPodAutoscalerBehavior$new(scale_down = NULL,
      scale_up = NULL)
    x <- V2HorizontalPodAutoscalerBehavior$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `scale_down`:

  [V2HPAScalingRules](https://ian-flores.github.io/rk8s/reference/V2HPAScalingRules.md).

- `scale_up`:

  [V2HPAScalingRules](https://ian-flores.github.io/rk8s/reference/V2HPAScalingRules.md).
