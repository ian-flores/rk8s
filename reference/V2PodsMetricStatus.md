# V2PodsMetricStatus

PodsMetricStatus indicates the current value of a metric describing each
pod in the current scale target (for example,
transactions-processed-per-second).

## Constructor


    V2PodsMetricStatus$new(current = NULL, metric = NULL)
    x <- V2PodsMetricStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `current`:

  [V2MetricValueStatus](https://ian-flores.github.io/rk8s/reference/V2MetricValueStatus.md).
  Required.

- `metric`:

  [V2MetricIdentifier](https://ian-flores.github.io/rk8s/reference/V2MetricIdentifier.md).
  Required.
