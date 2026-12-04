# V1JobSchedulingConfiguration

JobSchedulingConfiguration composes the reusable workload-aware
scheduling building blocks.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1JobSchedulingConfiguration$new(disruption_mode = NULL,
      resource_claims = NULL, scheduling_constraints = NULL,
      scheduling_policy = NULL)
    x <- V1JobSchedulingConfiguration$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `disruption_mode`:

  [V1alpha3WorkloadPodGroupDisruptionMode](https://ian-flores.github.io/rk8s/reference/V1alpha3WorkloadPodGroupDisruptionMode.md).

- `resource_claims`:

  List of
  [V1alpha3WorkloadPodGroupResourceClaim](https://ian-flores.github.io/rk8s/reference/V1alpha3WorkloadPodGroupResourceClaim.md).

- `scheduling_constraints`:

  [V1alpha3WorkloadPodGroupSchedulingConstraints](https://ian-flores.github.io/rk8s/reference/V1alpha3WorkloadPodGroupSchedulingConstraints.md).

- `scheduling_policy`:

  [V1alpha3WorkloadPodGroupSchedulingPolicy](https://ian-flores.github.io/rk8s/reference/V1alpha3WorkloadPodGroupSchedulingPolicy.md).
