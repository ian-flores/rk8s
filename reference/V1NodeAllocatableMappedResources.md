# V1NodeAllocatableMappedResources

NodeAllocatableMappedResources describes mapped node allocatable
resource allocations.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1NodeAllocatableMappedResources$new(name = NULL, quantity = NULL)
    x <- V1NodeAllocatableMappedResources$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `name`:

  String. Required.

- `quantity`:

  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).
  Required.
