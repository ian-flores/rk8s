# V1PriorityLevelConfigurationCondition

PriorityLevelConfigurationCondition defines the condition of priority
level.

## Details

Added in Kubernetes 1.29; clusters on older releases don't serve it.

## Constructor


    V1PriorityLevelConfigurationCondition$new(last_transition_time = NULL,
      message = NULL, reason = NULL, status = NULL, type = NULL)
    x <- V1PriorityLevelConfigurationCondition$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `last_transition_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `message`:

  String.

- `reason`:

  String.

- `status`:

  String.

- `type`:

  String. Required.
