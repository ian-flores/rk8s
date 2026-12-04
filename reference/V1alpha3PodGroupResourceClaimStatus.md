# V1alpha3PodGroupResourceClaimStatus

PodGroupResourceClaimStatus is stored in the PodGroupStatus for each
PodGroupResourceClaim which references a ResourceClaimTemplate. It
stores the generated name for the corresponding ResourceClaim.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3PodGroupResourceClaimStatus$new(name = NULL,
      resource_claim_name = NULL)
    x <- V1alpha3PodGroupResourceClaimStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `name`:

  String. Required.

- `resource_claim_name`:

  String.
