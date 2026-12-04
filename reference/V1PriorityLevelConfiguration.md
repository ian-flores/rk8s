# V1PriorityLevelConfiguration

PriorityLevelConfiguration represents the configuration of a priority
level.

## Details

Added in Kubernetes 1.29; clusters on older releases don't serve it.

## Constructor


    V1PriorityLevelConfiguration$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL, status = NULL)
    x <- V1PriorityLevelConfiguration$from_list(list(...))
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

  [V1PriorityLevelConfigurationSpec](https://ian-flores.github.io/rk8s/reference/V1PriorityLevelConfigurationSpec.md).
  Required.

- `status`:

  [V1PriorityLevelConfigurationStatus](https://ian-flores.github.io/rk8s/reference/V1PriorityLevelConfigurationStatus.md).
