# V1alpha3CompositePodGroupSpec

CompositePodGroupSpec defines the desired state of CompositePodGroup.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3CompositePodGroupSpec$new(disruption_mode = NULL,
      parent_composite_pod_group_name = NULL, preemption_policy = NULL,
      priority = NULL, priority_class_name = NULL,
      scheduling_constraints = NULL, scheduling_policy = NULL,
      workload_ref = NULL)
    x <- V1alpha3CompositePodGroupSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `disruption_mode`:

  [V1alpha3CompositeDisruptionMode](https://ian-flores.github.io/rk8s/reference/V1alpha3CompositeDisruptionMode.md).

- `parent_composite_pod_group_name`:

  String.

- `preemption_policy`:

  String.

- `priority`:

  Integer.

- `priority_class_name`:

  String.

- `scheduling_constraints`:

  [V1alpha3CompositePodGroupSchedulingConstraints](https://ian-flores.github.io/rk8s/reference/V1alpha3CompositePodGroupSchedulingConstraints.md).

- `scheduling_policy`:

  [V1alpha3CompositePodGroupSchedulingPolicy](https://ian-flores.github.io/rk8s/reference/V1alpha3CompositePodGroupSchedulingPolicy.md).
  Required.

- `workload_ref`:

  [V1alpha3WorkloadReference](https://ian-flores.github.io/rk8s/reference/V1alpha3WorkloadReference.md).
  Required.
