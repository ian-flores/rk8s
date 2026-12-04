# V1ReplicationController

ReplicationController represents the configuration of a replication
controller.

## Constructor


    V1ReplicationController$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL, status = NULL)
    x <- V1ReplicationController$from_list(list(...))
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

  [V1ReplicationControllerSpec](https://ian-flores.github.io/rk8s/reference/V1ReplicationControllerSpec.md).

- `status`:

  [V1ReplicationControllerStatus](https://ian-flores.github.io/rk8s/reference/V1ReplicationControllerStatus.md).
