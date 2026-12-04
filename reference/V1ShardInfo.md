# V1ShardInfo

ShardInfo describes the shard selector that was applied to produce a
list response. Its presence on a list response indicates the list is a
filtered subset.

## Details

Added in Kubernetes 1.36; clusters on older releases don't serve it.

## Constructor


    V1ShardInfo$new(selector = NULL)
    x <- V1ShardInfo$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `selector`:

  String. Required.
