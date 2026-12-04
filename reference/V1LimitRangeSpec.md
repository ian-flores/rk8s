# V1LimitRangeSpec

LimitRangeSpec defines a min/max usage limit for resources that match on
kind.

## Constructor


    V1LimitRangeSpec$new(limits = NULL)
    x <- V1LimitRangeSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `limits`:

  List of
  [V1LimitRangeItem](https://ian-flores.github.io/rk8s/reference/V1LimitRangeItem.md).
  Required.
