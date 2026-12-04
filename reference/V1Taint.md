# V1Taint

The node this Taint is attached to has the "effect" on any pod that does
not tolerate the Taint.

## Constructor


    V1Taint$new(effect = NULL, key = NULL, time_added = NULL, value = NULL)
    x <- V1Taint$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `effect`:

  String. Required.

- `key`:

  String. Required.

- `time_added`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `value`:

  String.
