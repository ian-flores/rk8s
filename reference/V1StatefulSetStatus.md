# V1StatefulSetStatus

StatefulSetStatus represents the current state of a StatefulSet.

## Constructor


    V1StatefulSetStatus$new(available_replicas = NULL,
      collision_count = NULL, conditions = NULL, current_replicas = NULL,
      current_revision = NULL, observed_generation = NULL,
      ready_replicas = NULL, replicas = NULL, update_revision = NULL,
      updated_replicas = NULL)
    x <- V1StatefulSetStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `available_replicas`:

  Integer.

- `collision_count`:

  Integer.

- `conditions`:

  List of
  [V1StatefulSetCondition](https://ian-flores.github.io/rk8s/reference/V1StatefulSetCondition.md).

- `current_replicas`:

  Integer.

- `current_revision`:

  String.

- `observed_generation`:

  Integer.

- `ready_replicas`:

  Integer.

- `replicas`:

  Integer. Required.

- `update_revision`:

  String.

- `updated_replicas`:

  Integer.
