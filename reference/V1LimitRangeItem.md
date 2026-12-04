# V1LimitRangeItem

LimitRangeItem defines a min/max usage limit for any resource that
matches on kind.

## Constructor


    V1LimitRangeItem$new(default = NULL, default_request = NULL, max = NULL,
      max_limit_request_ratio = NULL, min = NULL, type = NULL)
    x <- V1LimitRangeItem$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `default`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `default_request`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `max`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `max_limit_request_ratio`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `min`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `type`:

  String. Required.
