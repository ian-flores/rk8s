# V1DaemonSetSpec

DaemonSetSpec is the specification of a daemon set.

## Constructor


    V1DaemonSetSpec$new(min_ready_seconds = NULL,
      revision_history_limit = NULL, selector = NULL, template = NULL,
      update_strategy = NULL)
    x <- V1DaemonSetSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `min_ready_seconds`:

  Integer.

- `revision_history_limit`:

  Integer.

- `selector`:

  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).
  Required.

- `template`:

  [V1PodTemplateSpec](https://ian-flores.github.io/rk8s/reference/V1PodTemplateSpec.md).
  Required.

- `update_strategy`:

  [V1DaemonSetUpdateStrategy](https://ian-flores.github.io/rk8s/reference/V1DaemonSetUpdateStrategy.md).
