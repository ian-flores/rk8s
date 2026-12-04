# V2MetricStatus

MetricStatus describes the last-read state of a single metric.

## Constructor


    V2MetricStatus$new(container_resource = NULL, external = NULL,
      object = NULL, pods = NULL, resource = NULL, type = NULL)
    x <- V2MetricStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `container_resource`:

  [V2ContainerResourceMetricStatus](https://ian-flores.github.io/rk8s/reference/V2ContainerResourceMetricStatus.md).

- `external`:

  [V2ExternalMetricStatus](https://ian-flores.github.io/rk8s/reference/V2ExternalMetricStatus.md).

- `object`:

  [V2ObjectMetricStatus](https://ian-flores.github.io/rk8s/reference/V2ObjectMetricStatus.md).

- `pods`:

  [V2PodsMetricStatus](https://ian-flores.github.io/rk8s/reference/V2PodsMetricStatus.md).

- `resource`:

  [V2ResourceMetricStatus](https://ian-flores.github.io/rk8s/reference/V2ResourceMetricStatus.md).

- `type`:

  String. Required.
