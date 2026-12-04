# V1PriorityLevelConfigurationSpec

PriorityLevelConfigurationSpec specifies the configuration of a priority
level.

## Details

Added in Kubernetes 1.29; clusters on older releases don't serve it.

## Constructor


    V1PriorityLevelConfigurationSpec$new(exempt = NULL, limited = NULL,
      type = NULL)
    x <- V1PriorityLevelConfigurationSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `exempt`:

  [V1ExemptPriorityLevelConfiguration](https://ian-flores.github.io/rk8s/reference/V1ExemptPriorityLevelConfiguration.md).

- `limited`:

  [V1LimitedPriorityLevelConfiguration](https://ian-flores.github.io/rk8s/reference/V1LimitedPriorityLevelConfiguration.md).

- `type`:

  String. Required.
