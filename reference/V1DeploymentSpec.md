# V1DeploymentSpec

DeploymentSpec is the specification of the desired behavior of the
Deployment.

## Constructor


    V1DeploymentSpec$new(min_ready_seconds = NULL, paused = NULL,
      progress_deadline_seconds = NULL, replicas = NULL,
      revision_history_limit = NULL, selector = NULL, strategy = NULL,
      template = NULL)
    x <- V1DeploymentSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `min_ready_seconds`:

  Integer.

- `paused`:

  Logical.

- `progress_deadline_seconds`:

  Integer.

- `replicas`:

  Integer.

- `revision_history_limit`:

  Integer.

- `selector`:

  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).
  Required.

- `strategy`:

  [V1DeploymentStrategy](https://ian-flores.github.io/rk8s/reference/V1DeploymentStrategy.md).

- `template`:

  [V1PodTemplateSpec](https://ian-flores.github.io/rk8s/reference/V1PodTemplateSpec.md).
  Required.
