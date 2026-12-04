# V1LeaseList

LeaseList is a list of Lease objects.

## Constructor


    V1LeaseList$new(api_version = NULL, items = NULL, kind = NULL,
      metadata = NULL)
    x <- V1LeaseList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1Lease](https://ian-flores.github.io/rk8s/reference/V1Lease.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
