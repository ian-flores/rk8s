# V1DeploymentStrategy

DeploymentStrategy describes how to replace existing pods with new ones.

## Constructor


    V1DeploymentStrategy$new(rolling_update = NULL, type = NULL)
    x <- V1DeploymentStrategy$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `rolling_update`:

  [V1RollingUpdateDeployment](https://ian-flores.github.io/rk8s/reference/V1RollingUpdateDeployment.md).

- `type`:

  String.
