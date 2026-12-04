# V1Deployment

Deployment enables declarative updates for Pods and ReplicaSets.

## Constructor


    V1Deployment$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL, status = NULL)
    x <- V1Deployment$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `spec`:

  [V1DeploymentSpec](https://ian-flores.github.io/rk8s/reference/V1DeploymentSpec.md).
  Required.

- `status`:

  [V1DeploymentStatus](https://ian-flores.github.io/rk8s/reference/V1DeploymentStatus.md).
