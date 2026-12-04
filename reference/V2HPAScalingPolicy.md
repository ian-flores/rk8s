# V2HPAScalingPolicy

HPAScalingPolicy is a single policy which must hold true for a specified
past interval.

## Constructor


    V2HPAScalingPolicy$new(period_seconds = NULL, type = NULL, value = NULL)
    x <- V2HPAScalingPolicy$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `period_seconds`:

  Integer. Required.

- `type`:

  String. Required.

- `value`:

  Integer. Required.
