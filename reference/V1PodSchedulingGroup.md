# V1PodSchedulingGroup

PodSchedulingGroup identifies the runtime scheduling group instance that
a Pod belongs to. The scheduler uses this information to apply
workload-aware scheduling semantics. Exactly one field must be
specified.

## Details

Added in Kubernetes 1.36; clusters on older releases don't serve it.

## Constructor


    V1PodSchedulingGroup$new(pod_group_name = NULL)
    x <- V1PodSchedulingGroup$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `pod_group_name`:

  String.
