# V1NodeAllocatableOverheadResources

NodeAllocatableOverheadResources describes auxiliary overhead resource
allocations.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1NodeAllocatableOverheadResources$new(name = NULL,
      per_container = NULL, per_pod = NULL)
    x <- V1NodeAllocatableOverheadResources$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `name`:

  String. Required.

- `per_container`:

  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `per_pod`:

  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).
