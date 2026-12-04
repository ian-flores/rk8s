# V1beta1CompositePodGroupTemplate

CompositePodGroupTemplate represents a template for a CompositePodGroup
with a scheduling policy.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1beta1CompositePodGroupTemplate$new(composite_pod_group_templates = NULL,
      disruption_mode = NULL, name = NULL, pod_group_templates = NULL,
      preemption_policy = NULL, priority = NULL, priority_class_name = NULL,
      scheduling_constraints = NULL, scheduling_policy = NULL)
    x <- V1beta1CompositePodGroupTemplate$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `composite_pod_group_templates`:

  List of V1beta1CompositePodGroupTemplate.

- `disruption_mode`:

  [V1beta1CompositeDisruptionMode](https://ian-flores.github.io/rk8s/reference/V1beta1CompositeDisruptionMode.md).

- `name`:

  String. Required.

- `pod_group_templates`:

  List of
  [V1beta1PodGroupTemplate](https://ian-flores.github.io/rk8s/reference/V1beta1PodGroupTemplate.md).

- `preemption_policy`:

  String.

- `priority`:

  Integer.

- `priority_class_name`:

  String.

- `scheduling_constraints`:

  [V1beta1CompositePodGroupSchedulingConstraints](https://ian-flores.github.io/rk8s/reference/V1beta1CompositePodGroupSchedulingConstraints.md).

- `scheduling_policy`:

  [V1beta1CompositePodGroupSchedulingPolicy](https://ian-flores.github.io/rk8s/reference/V1beta1CompositePodGroupSchedulingPolicy.md).
  Required.
