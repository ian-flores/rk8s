# V1alpha1StorageVersionCondition

Describes the state of the storageVersion at a certain point.

## Constructor


    V1alpha1StorageVersionCondition$new(last_transition_time = NULL,
      message = NULL, observed_generation = NULL, reason = NULL,
      status = NULL, type = NULL)
    x <- V1alpha1StorageVersionCondition$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `last_transition_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `message`:

  String. Required.

- `observed_generation`:

  Integer.

- `reason`:

  String. Required.

- `status`:

  String. Required.

- `type`:

  String. Required.
