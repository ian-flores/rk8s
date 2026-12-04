# V1PodCondition

PodCondition contains details for the current condition of this pod.

## Constructor


    V1PodCondition$new(last_probe_time = NULL, last_transition_time = NULL,
      message = NULL, observed_generation = NULL, reason = NULL,
      status = NULL, type = NULL)
    x <- V1PodCondition$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `last_probe_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `last_transition_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `message`:

  String.

- `observed_generation`:

  Integer.

- `reason`:

  String.

- `status`:

  String. Required.

- `type`:

  String. Required.
