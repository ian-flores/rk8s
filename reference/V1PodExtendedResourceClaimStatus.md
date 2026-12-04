# V1PodExtendedResourceClaimStatus

PodExtendedResourceClaimStatus is stored in the PodStatus for the
extended resource requests backed by DRA. It stores the generated name
for the corresponding special ResourceClaim created by the scheduler.

## Details

Added in Kubernetes 1.34; clusters on older releases don't serve it.

## Constructor


    V1PodExtendedResourceClaimStatus$new(request_mappings = NULL,
      resource_claim_name = NULL)
    x <- V1PodExtendedResourceClaimStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `request_mappings`:

  List of
  [V1ContainerExtendedResourceRequest](https://ian-flores.github.io/rk8s/reference/V1ContainerExtendedResourceRequest.md).
  Required.

- `resource_claim_name`:

  String. Required.
