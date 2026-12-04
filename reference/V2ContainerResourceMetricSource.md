# V2ContainerResourceMetricSource

ContainerResourceMetricSource indicates how to scale on a resource
metric known to Kubernetes, as specified in requests and limits,
describing each pod in the current scale target (e.g. CPU or memory).
The values will be averaged together before being compared to the
target. Such metrics are built in to Kubernetes, and have special
scaling options on top of those available to normal per-pod metrics
using the "pods" source. Only one "target" type should be set.

## Constructor


    V2ContainerResourceMetricSource$new(container = NULL, name = NULL,
      target = NULL)
    x <- V2ContainerResourceMetricSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `container`:

  String. Required.

- `name`:

  String. Required.

- `target`:

  [V2MetricTarget](https://ian-flores.github.io/rk8s/reference/V2MetricTarget.md).
  Required.
