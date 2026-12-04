# V2ObjectMetricSource

ObjectMetricSource indicates how to scale on a metric describing a
kubernetes object (for example, hits-per-second on an Ingress object).

## Constructor


    V2ObjectMetricSource$new(described_object = NULL, metric = NULL,
      target = NULL)
    x <- V2ObjectMetricSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `described_object`:

  [V2CrossVersionObjectReference](https://ian-flores.github.io/rk8s/reference/V2CrossVersionObjectReference.md).
  Required.

- `metric`:

  [V2MetricIdentifier](https://ian-flores.github.io/rk8s/reference/V2MetricIdentifier.md).
  Required.

- `target`:

  [V2MetricTarget](https://ian-flores.github.io/rk8s/reference/V2MetricTarget.md).
  Required.
