# V1NodeCondition

NodeCondition contains condition information for a node.

## Constructor


    V1NodeCondition$new(last_heartbeat_time = NULL,
      last_transition_time = NULL, message = NULL, reason = NULL,
      status = NULL, type = NULL)
    x <- V1NodeCondition$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `last_heartbeat_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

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
