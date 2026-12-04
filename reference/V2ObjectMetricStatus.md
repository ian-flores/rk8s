# V2ObjectMetricStatus

ObjectMetricStatus indicates the current value of a metric describing a
kubernetes object (for example, hits-per-second on an Ingress object).

## Constructor


    V2ObjectMetricStatus$new(current = NULL, described_object = NULL,
      metric = NULL)
    x <- V2ObjectMetricStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `current`:

  [V2MetricValueStatus](https://ian-flores.github.io/rk8s/reference/V2MetricValueStatus.md).
  Required.

- `described_object`:

  [V2CrossVersionObjectReference](https://ian-flores.github.io/rk8s/reference/V2CrossVersionObjectReference.md).
  Required.

- `metric`:

  [V2MetricIdentifier](https://ian-flores.github.io/rk8s/reference/V2MetricIdentifier.md).
  Required.
