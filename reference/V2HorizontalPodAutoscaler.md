# V2HorizontalPodAutoscaler

HorizontalPodAutoscaler is the configuration for a horizontal pod
autoscaler, which automatically manages the replica count of any
resource implementing the scale subresource based on the metrics
specified.

## Constructor


    V2HorizontalPodAutoscaler$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL, status = NULL)
    x <- V2HorizontalPodAutoscaler$from_list(list(...))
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

  [V2HorizontalPodAutoscalerSpec](https://ian-flores.github.io/rk8s/reference/V2HorizontalPodAutoscalerSpec.md).
  Required.

- `status`:

  [V2HorizontalPodAutoscalerStatus](https://ian-flores.github.io/rk8s/reference/V2HorizontalPodAutoscalerStatus.md).
