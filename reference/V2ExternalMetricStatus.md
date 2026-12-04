# V2ExternalMetricStatus

ExternalMetricStatus indicates the current value of a global metric not
associated with any Kubernetes object.

## Constructor


    V2ExternalMetricStatus$new(current = NULL, metric = NULL)
    x <- V2ExternalMetricStatus$from_list(list(...))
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
