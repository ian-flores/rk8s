# V1HorizontalPodAutoscaler

configuration of a horizontal pod autoscaler.

## Constructor


    V1HorizontalPodAutoscaler$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL, status = NULL)
    x <- V1HorizontalPodAutoscaler$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `spec`:

  [V1HorizontalPodAutoscalerSpec](https://ian-flores.github.io/rk8s/reference/V1HorizontalPodAutoscalerSpec.md).
  Required.

- `status`:

  [V1HorizontalPodAutoscalerStatus](https://ian-flores.github.io/rk8s/reference/V1HorizontalPodAutoscalerStatus.md).
