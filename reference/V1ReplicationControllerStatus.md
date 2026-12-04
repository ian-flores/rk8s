# V1ReplicationControllerStatus

ReplicationControllerStatus represents the current status of a
replication controller.

## Constructor


    V1ReplicationControllerStatus$new(available_replicas = NULL,
      conditions = NULL, fully_labeled_replicas = NULL,
      observed_generation = NULL, ready_replicas = NULL, replicas = NULL)
    x <- V1ReplicationControllerStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `available_replicas`:

  Integer.

- `conditions`:

  List of
  [V1ReplicationControllerCondition](https://ian-flores.github.io/rk8s/reference/V1ReplicationControllerCondition.md).

- `fully_labeled_replicas`:

  Integer.

- `observed_generation`:

  Integer.

- `ready_replicas`:

  Integer.

- `replicas`:

  Integer. Required.
