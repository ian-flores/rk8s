# V1ListMeta

ListMeta describes metadata that synthetic resources must have,
including lists and various status objects. A resource may have only one
of {ObjectMeta, ListMeta}.

## Constructor


    V1ListMeta$new(continue = NULL, remaining_item_count = NULL,
      resource_version = NULL, self_link = NULL, shard_info = NULL)
    x <- V1ListMeta$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `continue`:

  String.

- `remaining_item_count`:

  Integer.

- `resource_version`:

  String.

- `self_link`:

  String.

- `shard_info`:

  [V1ShardInfo](https://ian-flores.github.io/rk8s/reference/V1ShardInfo.md).
