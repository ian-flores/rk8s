# V1ReplicaSet

ReplicaSet ensures that a specified number of pod replicas are running
at any given time.

## Constructor


    V1ReplicaSet$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL, status = NULL)
    x <- V1ReplicaSet$from_list(list(...))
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

  [V1ReplicaSetSpec](https://ian-flores.github.io/rk8s/reference/V1ReplicaSetSpec.md).
  Required.

- `status`:

  [V1ReplicaSetStatus](https://ian-flores.github.io/rk8s/reference/V1ReplicaSetStatus.md).
