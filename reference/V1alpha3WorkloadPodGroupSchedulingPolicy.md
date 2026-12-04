# V1alpha3WorkloadPodGroupSchedulingPolicy

WorkloadPodGroupSchedulingPolicy defines the scheduling policy for a
group of pods managed by a workload controller. Exactly one policy must
be set.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3WorkloadPodGroupSchedulingPolicy$new(basic = NULL, gang = NULL)
    x <- V1alpha3WorkloadPodGroupSchedulingPolicy$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `basic`:

  [V1alpha3WorkloadPodGroupBasicSchedulingPolicy](https://ian-flores.github.io/rk8s/reference/V1alpha3WorkloadPodGroupBasicSchedulingPolicy.md).

- `gang`:

  [V1alpha3WorkloadPodGroupGangSchedulingPolicy](https://ian-flores.github.io/rk8s/reference/V1alpha3WorkloadPodGroupGangSchedulingPolicy.md).
