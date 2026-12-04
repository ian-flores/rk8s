# ResourceV1ResourceClaim

ResourceClaim describes a request for access to resources in the
cluster, for use by workloads. For example, if a workload needs an
accelerator device with specific properties, this is how that request is
expressed. The status stanza tracks whether this claim has been
satisfied and what specific resources have been allocated.

## Details

Added in Kubernetes 1.34; clusters on older releases don't serve it.

## Constructor


    ResourceV1ResourceClaim$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL, status = NULL)
    x <- ResourceV1ResourceClaim$from_list(list(...))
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

  [V1ResourceClaimSpec](https://ian-flores.github.io/rk8s/reference/V1ResourceClaimSpec.md).

- `status`:

  [V1ResourceClaimStatus](https://ian-flores.github.io/rk8s/reference/V1ResourceClaimStatus.md).
