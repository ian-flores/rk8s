# V1HorizontalPodAutoscalerList

list of horizontal pod autoscaler objects.

## Constructor


    V1HorizontalPodAutoscalerList$new(api_version = NULL, items = NULL,
      kind = NULL, metadata = NULL)
    x <- V1HorizontalPodAutoscalerList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1HorizontalPodAutoscaler](https://ian-flores.github.io/rk8s/reference/V1HorizontalPodAutoscaler.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
