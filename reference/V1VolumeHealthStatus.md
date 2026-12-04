# V1VolumeHealthStatus

VolumeHealthStatus contains health information for a volume reported by
the CSI controller plugin.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1VolumeHealthStatus$new(health_conditions = NULL,
      last_transition_time = NULL)
    x <- V1VolumeHealthStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `health_conditions`:

  List of
  [V1VolumeHealthCondition](https://ian-flores.github.io/rk8s/reference/V1VolumeHealthCondition.md).

- `last_transition_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).
