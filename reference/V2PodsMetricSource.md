# V2PodsMetricSource

PodsMetricSource indicates how to scale on a metric describing each pod
in the current scale target (for example,
transactions-processed-per-second). The values will be averaged together
before being compared to the target value.

## Constructor


    V2PodsMetricSource$new(metric = NULL, target = NULL)
    x <- V2PodsMetricSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `metric`:

  [V2MetricIdentifier](https://ian-flores.github.io/rk8s/reference/V2MetricIdentifier.md).
  Required.

- `target`:

  [V2MetricTarget](https://ian-flores.github.io/rk8s/reference/V2MetricTarget.md).
  Required.
