# V1PodResourceClaim

PodResourceClaim references exactly one ResourceClaim, either directly
or by naming a ResourceClaimTemplate which is then turned into a
ResourceClaim for the pod.

## Details

It adds a name to it that uniquely identifies the ResourceClaim inside
the Pod. Containers that need access to the ResourceClaim reference it
with this name.

When the DRAWorkloadResourceClaims feature gate is enabled and this Pod
belongs to a PodGroup, a PodResourceClaim is matched to a
PodGroupResourceClaim if all of their fields are equal (Name,
ResourceClaimName, and ResourceClaimTemplateName). A matched claim
references a single ResourceClaim shared across all Pods in the
PodGroup, reserved for the PodGroup in ResourceClaimStatus.ReservedFor
rather than for individual Pods.

## Constructor


    V1PodResourceClaim$new(name = NULL, resource_claim_name = NULL,
      resource_claim_template_name = NULL)
    x <- V1PodResourceClaim$from_list(list(...))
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
