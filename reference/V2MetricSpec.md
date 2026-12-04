# V2MetricSpec

MetricSpec specifies how to scale based on a single metric (only
\`type\` and one other matching field should be set at once).

## Constructor


    V2MetricSpec$new(container_resource = NULL, external = NULL,
      object = NULL, pods = NULL, resource = NULL, type = NULL)
    x <- V2MetricSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `container_resource`:

  [V2ContainerResourceMetricSource](https://ian-flores.github.io/rk8s/reference/V2ContainerResourceMetricSource.md).

- `external`:

  [V2ExternalMetricSource](https://ian-flores.github.io/rk8s/reference/V2ExternalMetricSource.md).

- `object`:

  [V2ObjectMetricSource](https://ian-flores.github.io/rk8s/reference/V2ObjectMetricSource.md).

- `pods`:

  [V2PodsMetricSource](https://ian-flores.github.io/rk8s/reference/V2PodsMetricSource.md).

- `resource`:

  [V2ResourceMetricSource](https://ian-flores.github.io/rk8s/reference/V2ResourceMetricSource.md).

- `type`:

  String. Required.
