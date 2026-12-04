# V2ExternalMetricSource

ExternalMetricSource indicates how to scale on a metric not associated
with any Kubernetes object (for example length of queue in cloud
messaging service, or QPS from loadbalancer running outside of cluster).

## Constructor


    V2ExternalMetricSource$new(metric = NULL, target = NULL)
    x <- V2ExternalMetricSource$from_list(list(...))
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
