# V1alpha3WorkloadPodGroupResourceClaim

WorkloadPodGroupResourceClaim references a dynamic resource claim that
is shared across pods in the group.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3WorkloadPodGroupResourceClaim$new(name = NULL,
      resource_claim_name = NULL, resource_claim_template_name = NULL)
    x <- V1alpha3WorkloadPodGroupResourceClaim$from_list(list(...))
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
