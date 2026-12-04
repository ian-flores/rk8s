# V1StatefulSetUpdateStrategy

StatefulSetUpdateStrategy indicates the strategy that the StatefulSet
controller will use to perform updates. It includes any additional
parameters necessary to perform the update for the indicated strategy.

## Constructor


    V1StatefulSetUpdateStrategy$new(rolling_update = NULL, type = NULL)
    x <- V1StatefulSetUpdateStrategy$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `rolling_update`:

  [V1RollingUpdateStatefulSetStrategy](https://ian-flores.github.io/rk8s/reference/V1RollingUpdateStatefulSetStrategy.md).

- `type`:

  String.
