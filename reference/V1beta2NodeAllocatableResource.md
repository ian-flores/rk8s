# V1beta2NodeAllocatableResource

NodeAllocatableResource defines the translation between the DRA
device/capacity units requested to the corresponding quantity of the
node allocatable resource. At least one of Mapping or Overhead must be
specified. Not specifying either is an invalid configuration.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1beta2NodeAllocatableResource$new(mapping = NULL, overhead = NULL)
    x <- V1beta2NodeAllocatableResource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `mapping`:

  [V1beta2NodeAllocatableMapping](https://ian-flores.github.io/rk8s/reference/V1beta2NodeAllocatableMapping.md).

- `overhead`:

  [V1beta2NodeAllocatableOverhead](https://ian-flores.github.io/rk8s/reference/V1beta2NodeAllocatableOverhead.md).
