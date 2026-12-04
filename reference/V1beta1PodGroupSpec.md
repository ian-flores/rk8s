# V1beta1PodGroupSpec

PodGroupSpec defines the desired state of a PodGroup.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1beta1PodGroupSpec$new(disruption_mode = NULL,
      parent_composite_pod_group_name = NULL, preemption_policy = NULL,
      priority = NULL, priority_class_name = NULL, resource_claims = NULL,
      scheduling_constraints = NULL, scheduling_policy = NULL,
      workload_ref = NULL)
    x <- V1beta1PodGroupSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `disruption_mode`:

  [V1beta1DisruptionMode](https://ian-flores.github.io/rk8s/reference/V1beta1DisruptionMode.md).

- `parent_composite_pod_group_name`:

  String.

- `preemption_policy`:

  String.

- `priority`:

  Integer.

- `priority_class_name`:

  String.

- `resource_claims`:

  List of
  [V1beta1PodGroupResourceClaim](https://ian-flores.github.io/rk8s/reference/V1beta1PodGroupResourceClaim.md).

- `scheduling_constraints`:

  [V1beta1PodGroupSchedulingConstraints](https://ian-flores.github.io/rk8s/reference/V1beta1PodGroupSchedulingConstraints.md).

- `scheduling_policy`:

  [V1beta1PodGroupSchedulingPolicy](https://ian-flores.github.io/rk8s/reference/V1beta1PodGroupSchedulingPolicy.md).
  Required.

- `workload_ref`:

  [V1beta1WorkloadReference](https://ian-flores.github.io/rk8s/reference/V1beta1WorkloadReference.md).
