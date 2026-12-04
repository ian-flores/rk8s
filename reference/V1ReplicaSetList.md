# V1ReplicaSetList

ReplicaSetList is a collection of ReplicaSets.

## Constructor


    V1ReplicaSetList$new(api_version = NULL, items = NULL, kind = NULL,
      metadata = NULL)
    x <- V1ReplicaSetList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1ReplicaSet](https://ian-flores.github.io/rk8s/reference/V1ReplicaSet.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
