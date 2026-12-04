# V1ReplicationControllerList

ReplicationControllerList is a collection of replication controllers.

## Constructor


    V1ReplicationControllerList$new(api_version = NULL, items = NULL,
      kind = NULL, metadata = NULL)
    x <- V1ReplicationControllerList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1ReplicationController](https://ian-flores.github.io/rk8s/reference/V1ReplicationController.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
