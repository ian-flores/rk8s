# V1PodAntiAffinity

Pod anti affinity is a group of inter pod anti affinity scheduling
rules.

## Constructor


    V1PodAntiAffinity$new(preferred_during_scheduling_ignored_during_execution = NULL,
      required_during_scheduling_ignored_during_execution = NULL)
    x <- V1PodAntiAffinity$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `preferred_during_scheduling_ignored_during_execution`:

  List of
  [V1WeightedPodAffinityTerm](https://ian-flores.github.io/rk8s/reference/V1WeightedPodAffinityTerm.md).

- `required_during_scheduling_ignored_during_execution`:

  List of
  [V1PodAffinityTerm](https://ian-flores.github.io/rk8s/reference/V1PodAffinityTerm.md).
