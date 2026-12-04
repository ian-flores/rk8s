# V1ComponentCondition

Information about the condition of a component.

## Constructor


    V1ComponentCondition$new(error = NULL, message = NULL, status = NULL,
      type = NULL)
    x <- V1ComponentCondition$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `error`:

  String.

- `message`:

  String.

- `status`:

  String. Required.

- `type`:

  String. Required.
