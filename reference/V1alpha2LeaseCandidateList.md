# V1alpha2LeaseCandidateList

LeaseCandidateList is a list of Lease objects.

## Details

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1alpha2LeaseCandidateList$new(api_version = NULL, items = NULL,
      kind = NULL, metadata = NULL)
    x <- V1alpha2LeaseCandidateList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1alpha2LeaseCandidate](https://ian-flores.github.io/rk8s/reference/V1alpha2LeaseCandidate.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
