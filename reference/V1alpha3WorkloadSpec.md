# V1alpha3WorkloadSpec

WorkloadSpec defines the desired state of a Workload.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3WorkloadSpec$new(composite_pod_group_templates = NULL,
      controller_ref = NULL, pod_group_templates = NULL)
    x <- V1alpha3WorkloadSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `composite_pod_group_templates`:

  List of
  [V1alpha3CompositePodGroupTemplate](https://ian-flores.github.io/rk8s/reference/V1alpha3CompositePodGroupTemplate.md).

- `controller_ref`:

  [V1alpha3TypedLocalObjectReference](https://ian-flores.github.io/rk8s/reference/V1alpha3TypedLocalObjectReference.md).

- `pod_group_templates`:

  List of
  [V1alpha3PodGroupTemplate](https://ian-flores.github.io/rk8s/reference/V1alpha3PodGroupTemplate.md).
