# V1NodeAllocatableResourceClaimStatus

NodeAllocatableResourceClaimStatus describes the status of node
allocatable resources allocated via DRA.

## Details

Added in Kubernetes 1.36; clusters on older releases don't serve it.

## Constructor


    V1NodeAllocatableResourceClaimStatus$new(containers = NULL,
      mapping = NULL, overhead = NULL, resource_claim_name = NULL)
    x <- V1NodeAllocatableResourceClaimStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `containers`:

  List of strings.

- `mapping`:

  List of
  [V1NodeAllocatableMappedResources](https://ian-flores.github.io/rk8s/reference/V1NodeAllocatableMappedResources.md).

- `overhead`:

  List of
  [V1NodeAllocatableOverheadResources](https://ian-flores.github.io/rk8s/reference/V1NodeAllocatableOverheadResources.md).

- `resource_claim_name`:

  String. Required.
