# V1PersistentVolumeStatus

PersistentVolumeStatus is the current status of a persistent volume.

## Constructor


    V1PersistentVolumeStatus$new(last_phase_transition_time = NULL,
      message = NULL, phase = NULL, reason = NULL)
    x <- V1PersistentVolumeStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `last_phase_transition_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `message`:

  String.

- `phase`:

  String.

- `reason`:

  String.
