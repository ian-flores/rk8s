# V1alpha3WorkloadPodGroupDisruptionMode

WorkloadPodGroupDisruptionMode defines how individual pods within a
group can be disrupted. Exactly one mode must be set.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3WorkloadPodGroupDisruptionMode$new(all = NULL, single = NULL)
    x <- V1alpha3WorkloadPodGroupDisruptionMode$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `all`:

  [V1alpha3WorkloadPodGroupAllDisruptionMode](https://ian-flores.github.io/rk8s/reference/V1alpha3WorkloadPodGroupAllDisruptionMode.md).

- `single`:

  [V1alpha3WorkloadPodGroupSingleDisruptionMode](https://ian-flores.github.io/rk8s/reference/V1alpha3WorkloadPodGroupSingleDisruptionMode.md).
