# V1beta1NodeAllocatableResource

NodeAllocatableResource defines the translation between the DRA
device/capacity units requested to the corresponding quantity of the
node allocatable resource. At least one of Mapping or Overhead must be
specified. Not specifying either is an invalid configuration.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1beta1NodeAllocatableResource$new(mapping = NULL, overhead = NULL)
    x <- V1beta1NodeAllocatableResource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `mapping`:

  [V1beta1NodeAllocatableMapping](https://ian-flores.github.io/rk8s/reference/V1beta1NodeAllocatableMapping.md).

- `overhead`:

  [V1beta1NodeAllocatableOverhead](https://ian-flores.github.io/rk8s/reference/V1beta1NodeAllocatableOverhead.md).
