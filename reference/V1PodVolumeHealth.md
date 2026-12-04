# V1PodVolumeHealth

PodVolumeHealth contains health information for a volume used by a pod,
reported by the CSI node plugin via the kubelet.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1PodVolumeHealth$new(health_conditions = NULL,
      last_transition_time = NULL, name = NULL)
    x <- V1PodVolumeHealth$from_list(list(...))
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

- `name`:

  String. Required.
