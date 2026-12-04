# V1APIServiceCondition

APIServiceCondition describes the state of an APIService at a particular
point

## Constructor


    V1APIServiceCondition$new(last_transition_time = NULL, message = NULL,
      reason = NULL, status = NULL, type = NULL)
    x <- V1APIServiceCondition$from_list(list(...))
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
