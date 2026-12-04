# V1LimitRangeList

LimitRangeList is a list of LimitRange items.

## Constructor


    V1LimitRangeList$new(api_version = NULL, items = NULL, kind = NULL,
      metadata = NULL)
    x <- V1LimitRangeList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1LimitRange](https://ian-flores.github.io/rk8s/reference/V1LimitRange.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
