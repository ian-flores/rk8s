# V1NodePodPreemptionPolicy

NodePodPreemptionPolicy defines the node-level policies governing
preemption for pods on this node.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1NodePodPreemptionPolicy$new(disable_resize_preemption = NULL)
    x <- V1NodePodPreemptionPolicy$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `disable_resize_preemption`:

  List of strings.
