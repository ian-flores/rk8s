# V1DaemonSetList

DaemonSetList is a collection of daemon sets.

## Constructor


    V1DaemonSetList$new(api_version = NULL, items = NULL, kind = NULL,
      metadata = NULL)
    x <- V1DaemonSetList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1DaemonSet](https://ian-flores.github.io/rk8s/reference/V1DaemonSet.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
