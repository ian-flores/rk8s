# V1PriorityLevelConfigurationStatus

PriorityLevelConfigurationStatus represents the current state of a
"request-priority".

## Details

Added in Kubernetes 1.29; clusters on older releases don't serve it.

## Constructor


    V1PriorityLevelConfigurationStatus$new(conditions = NULL)
    x <- V1PriorityLevelConfigurationStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `conditions`:

  List of
  [V1PriorityLevelConfigurationCondition](https://ian-flores.github.io/rk8s/reference/V1PriorityLevelConfigurationCondition.md).
