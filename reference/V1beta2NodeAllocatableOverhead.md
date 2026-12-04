# V1beta2NodeAllocatableOverhead

NodeAllocatableOverhead defines auxiliary resource overheads incurred
when allocating a device. Overheads can be specified as a fixed cost per
pod referencing the claim, a variable cost per container reference, or
both. Kubelet accounts for this overhead by adding it to both the
pod-level and container-level cgroups of referencing containers.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1beta2NodeAllocatableOverhead$new(per_container = NULL, per_pod = NULL)
    x <- V1beta2NodeAllocatableOverhead$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `per_container`:

  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `per_pod`:

  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).
