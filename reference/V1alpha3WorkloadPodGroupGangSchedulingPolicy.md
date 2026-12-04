# V1alpha3WorkloadPodGroupGangSchedulingPolicy

WorkloadPodGroupGangSchedulingPolicy defines the parameters for gang
(all-or-nothing) scheduling.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3WorkloadPodGroupGangSchedulingPolicy$new(min_count = NULL)
    x <- V1alpha3WorkloadPodGroupGangSchedulingPolicy$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `min_count`:

  Integer.
