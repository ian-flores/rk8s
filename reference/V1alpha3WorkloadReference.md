# V1alpha3WorkloadReference

WorkloadReference references the Workload object together with the
template that was used to create a particular PodGroup.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3WorkloadReference$new(template_name = NULL,
      workload_name = NULL)
    x <- V1alpha3WorkloadReference$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `template_name`:

  String. Required.

- `workload_name`:

  String. Required.
