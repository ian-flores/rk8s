# V1DeploymentStatus

DeploymentStatus is the most recently observed status of the Deployment.

## Constructor


    V1DeploymentStatus$new(available_replicas = NULL,
      collision_count = NULL, conditions = NULL, observed_generation = NULL,
      ready_replicas = NULL, replicas = NULL, terminating_replicas = NULL,
      unavailable_replicas = NULL, updated_replicas = NULL)
    x <- V1DeploymentStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `available_replicas`:

  Integer.

- `collision_count`:

  Integer.

- `conditions`:

  List of
  [V1DeploymentCondition](https://ian-flores.github.io/rk8s/reference/V1DeploymentCondition.md).

- `observed_generation`:

  Integer.

- `ready_replicas`:

  Integer.

- `replicas`:

  Integer.

- `terminating_replicas`:

  Integer.

- `unavailable_replicas`:

  Integer.

- `updated_replicas`:

  Integer.
