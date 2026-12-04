# V1Node

Node is a worker node in Kubernetes. Each node will have a unique
identifier in the cache (i.e. in etcd).

## Constructor


    V1Node$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL, status = NULL)
    x <- V1Node$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `spec`:

  [V1NodeSpec](https://ian-flores.github.io/rk8s/reference/V1NodeSpec.md).

- `status`:

  [V1NodeStatus](https://ian-flores.github.io/rk8s/reference/V1NodeStatus.md).
