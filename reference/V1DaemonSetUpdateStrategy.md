# V1DaemonSetUpdateStrategy

DaemonSetUpdateStrategy is a struct used to control the update strategy
for a DaemonSet.

## Constructor


    V1DaemonSetUpdateStrategy$new(rolling_update = NULL, type = NULL)
    x <- V1DaemonSetUpdateStrategy$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `rolling_update`:

  [V1RollingUpdateDaemonSet](https://ian-flores.github.io/rk8s/reference/V1RollingUpdateDaemonSet.md).

- `type`:

  String.
