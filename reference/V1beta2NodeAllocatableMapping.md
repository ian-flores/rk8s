# V1beta2NodeAllocatableMapping

NodeAllocatableMapping defines how a DRA allocation directly translates
into a node allocatable resource quantity. The mapping can be derived
from either the count of allocated devices (via deviceMultiplier) or the
specific capacity consumed (via capacityKey and capacityMultiplier).
These options are mutually exclusive. Kubelet adds this mapped resource
quantity from claim to both requests and limits at the pod-level cgroup,
and to limits at the container-level cgroup for each container
referencing the claim.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1beta2NodeAllocatableMapping$new(capacity_key = NULL,
      capacity_multiplier = NULL, device_multiplier = NULL)
    x <- V1beta2NodeAllocatableMapping$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `capacity_key`:

  String.

- `capacity_multiplier`:

  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `device_multiplier`:

  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).
