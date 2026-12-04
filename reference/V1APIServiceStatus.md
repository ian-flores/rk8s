# V1APIServiceStatus

APIServiceStatus contains derived information about an API server

## Constructor


    V1APIServiceStatus$new(conditions = NULL)
    x <- V1APIServiceStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `conditions`:

  List of
  [V1APIServiceCondition](https://ian-flores.github.io/rk8s/reference/V1APIServiceCondition.md).
