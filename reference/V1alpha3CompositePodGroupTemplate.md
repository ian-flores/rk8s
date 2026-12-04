# V1alpha3CompositePodGroupTemplate

CompositePodGroupTemplate represents a template for a CompositePodGroup
with a scheduling policy.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3CompositePodGroupTemplate$new(composite_pod_group_templates = NULL,
      disruption_mode = NULL, name = NULL, pod_group_templates = NULL,
      preemption_policy = NULL, priority = NULL, priority_class_name = NULL,
      scheduling_constraints = NULL, scheduling_policy = NULL)
    x <- V1alpha3CompositePodGroupTemplate$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `composite_pod_group_templates`:

  List of V1alpha3CompositePodGroupTemplate.

- `disruption_mode`:

  [V1alpha3CompositeDisruptionMode](https://ian-flores.github.io/rk8s/reference/V1alpha3CompositeDisruptionMode.md).

- `name`:

  String. Required.

- `pod_group_templates`:

  List of
  [V1alpha3PodGroupTemplate](https://ian-flores.github.io/rk8s/reference/V1alpha3PodGroupTemplate.md).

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
