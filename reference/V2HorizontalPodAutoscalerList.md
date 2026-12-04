# V2HorizontalPodAutoscalerList

HorizontalPodAutoscalerList is a list of horizontal pod autoscaler
objects.

## Constructor


    V2HorizontalPodAutoscalerList$new(api_version = NULL, items = NULL,
      kind = NULL, metadata = NULL)
    x <- V2HorizontalPodAutoscalerList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V2HorizontalPodAutoscaler](https://ian-flores.github.io/rk8s/reference/V2HorizontalPodAutoscaler.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
