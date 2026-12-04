# V2MetricIdentifier

MetricIdentifier defines the name and optionally selector for a metric

## Constructor


    V2MetricIdentifier$new(name = NULL, selector = NULL)
    x <- V2MetricIdentifier$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `name`:

  String. Required.

- `selector`:

  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).
