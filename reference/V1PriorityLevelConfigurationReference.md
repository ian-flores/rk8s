# V1PriorityLevelConfigurationReference

PriorityLevelConfigurationReference contains information that points to
the "request-priority" being used.

## Details

Added in Kubernetes 1.29; clusters on older releases don't serve it.

## Constructor


    V1PriorityLevelConfigurationReference$new(name = NULL)
    x <- V1PriorityLevelConfigurationReference$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `name`:

  String. Required.
