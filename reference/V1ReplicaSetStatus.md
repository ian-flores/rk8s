# V1ReplicaSetStatus

ReplicaSetStatus represents the current status of a ReplicaSet.

## Constructor


    V1ReplicaSetStatus$new(available_replicas = NULL, conditions = NULL,
      fully_labeled_replicas = NULL, observed_generation = NULL,
      ready_replicas = NULL, replicas = NULL, terminating_replicas = NULL)
    x <- V1ReplicaSetStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `available_replicas`:

  Integer.

- `conditions`:

  List of
  [V1ReplicaSetCondition](https://ian-flores.github.io/rk8s/reference/V1ReplicaSetCondition.md).

- `fully_labeled_replicas`:

  Integer.

- `observed_generation`:

  Integer.

- `ready_replicas`:

  Integer.

- `replicas`:

  Integer. Required.

- `terminating_replicas`:

  Integer.
