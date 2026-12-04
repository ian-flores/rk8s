# V1ReplicationControllerCondition

ReplicationControllerCondition describes the state of a replication
controller at a certain point.

## Constructor


    V1ReplicationControllerCondition$new(last_transition_time = NULL,
      message = NULL, reason = NULL, status = NULL, type = NULL)
    x <- V1ReplicationControllerCondition$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `last_transition_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `message`:

  String.

- `reason`:

  String.

- `status`:

  String. Required.

- `type`:

  String. Required.
