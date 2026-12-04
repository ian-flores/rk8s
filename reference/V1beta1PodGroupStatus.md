# V1beta1PodGroupStatus

PodGroupStatus represents information about the status of a pod group.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1beta1PodGroupStatus$new(conditions = NULL,
      resource_claim_statuses = NULL)
    x <- V1beta1PodGroupStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `conditions`:

  List of
  [V1Condition](https://ian-flores.github.io/rk8s/reference/V1Condition.md).

- `resource_claim_statuses`:

  List of
  [V1beta1PodGroupResourceClaimStatus](https://ian-flores.github.io/rk8s/reference/V1beta1PodGroupResourceClaimStatus.md).
