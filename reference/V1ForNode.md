# V1ForNode

ForNode provides information about which nodes should consume this
endpoint.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1ForNode$new(name = NULL)
    x <- V1ForNode$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `name`:

  String. Required.
