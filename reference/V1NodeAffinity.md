# V1NodeAffinity

Node affinity is a group of node affinity scheduling rules.

## Constructor


    V1NodeAffinity$new(preferred_during_scheduling_ignored_during_execution = NULL,
      required_during_scheduling_ignored_during_execution = NULL)
    x <- V1NodeAffinity$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `preferred_during_scheduling_ignored_during_execution`:

  List of
  [V1PreferredSchedulingTerm](https://ian-flores.github.io/rk8s/reference/V1PreferredSchedulingTerm.md).

- `required_during_scheduling_ignored_during_execution`:

  [V1NodeSelector](https://ian-flores.github.io/rk8s/reference/V1NodeSelector.md).
