# V1alpha3PodGroupSchedulingConstraints

PodGroupSchedulingConstraints defines scheduling constraints (e.g.
topology) for a PodGroup.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3PodGroupSchedulingConstraints$new(topology = NULL)
    x <- V1alpha3PodGroupSchedulingConstraints$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `topology`:

  List of
  [V1alpha3TopologyConstraint](https://ian-flores.github.io/rk8s/reference/V1alpha3TopologyConstraint.md).
