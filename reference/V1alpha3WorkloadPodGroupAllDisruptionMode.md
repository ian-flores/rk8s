# V1alpha3WorkloadPodGroupAllDisruptionMode

WorkloadPodGroupAllDisruptionMode indicates that all pods in the group
must be disrupted together.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3WorkloadPodGroupAllDisruptionMode$new(value = NULL)
    x <- V1alpha3WorkloadPodGroupAllDisruptionMode$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `value`:

  The value as sent on the wire (a string, number or list).
