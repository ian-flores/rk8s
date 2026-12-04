# V1beta1ResourceClaim

ResourceClaim describes a request for access to resources in the
cluster, for use by workloads. For example, if a workload needs an
accelerator device with specific properties, this is how that request is
expressed. The status stanza tracks whether this claim has been
satisfied and what specific resources have been allocated.

## Details

This is an alpha type and requires enabling the
DynamicResourceAllocation feature gate.

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1beta1ResourceClaim$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL, status = NULL)
    x <- V1beta1ResourceClaim$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `spec`:

  [V1beta1ResourceClaimSpec](https://ian-flores.github.io/rk8s/reference/V1beta1ResourceClaimSpec.md).

- `status`:

  [V1beta1ResourceClaimStatus](https://ian-flores.github.io/rk8s/reference/V1beta1ResourceClaimStatus.md).
