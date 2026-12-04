# V1alpha3PodGroupResourceClaim

PodGroupResourceClaim references exactly one ResourceClaim, either
directly or by naming a ResourceClaimTemplate which is then turned into
a ResourceClaim for the PodGroup.

## Details

It adds a name to it that uniquely identifies the ResourceClaim inside
the PodGroup. Pods that need access to the ResourceClaim define a
matching reference in its own Spec.ResourceClaims. The Pod's claim must
match all fields of the PodGroup's claim exactly.

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3PodGroupResourceClaim$new(name = NULL,
      resource_claim_name = NULL, resource_claim_template_name = NULL)
    x <- V1alpha3PodGroupResourceClaim$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `name`:

  String. Required.

- `resource_claim_name`:

  String.

- `resource_claim_template_name`:

  String.
