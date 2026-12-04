# V1RuntimeClassList

RuntimeClassList is a list of RuntimeClass objects.

## Constructor


    V1RuntimeClassList$new(api_version = NULL, items = NULL, kind = NULL,
      metadata = NULL)
    x <- V1RuntimeClassList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1RuntimeClass](https://ian-flores.github.io/rk8s/reference/V1RuntimeClass.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
