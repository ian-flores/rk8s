# V1alpha3WorkloadPodGroupSchedulingConstraints

WorkloadPodGroupSchedulingConstraints defines leaf-level scheduling
constraints, such as topology.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3WorkloadPodGroupSchedulingConstraints$new(topology = NULL)
    x <- V1alpha3WorkloadPodGroupSchedulingConstraints$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `topology`:

  List of
  [V1alpha3TopologyConstraint](https://ian-flores.github.io/rk8s/reference/V1alpha3TopologyConstraint.md).
