# V2ContainerResourceMetricStatus

ContainerResourceMetricStatus indicates the current value of a resource
metric known to Kubernetes, as specified in requests and limits,
describing a single container in each pod in the current scale target
(e.g. CPU or memory). Such metrics are built in to Kubernetes, and have
special scaling options on top of those available to normal per-pod
metrics using the "pods" source.

## Constructor


    V2ContainerResourceMetricStatus$new(container = NULL, current = NULL,
      name = NULL)
    x <- V2ContainerResourceMetricStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `container`:

  String. Required.

- `current`:

  [V2MetricValueStatus](https://ian-flores.github.io/rk8s/reference/V2MetricValueStatus.md).
  Required.

- `name`:

  String. Required.
