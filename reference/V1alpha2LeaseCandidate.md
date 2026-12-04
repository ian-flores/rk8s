# V1alpha2LeaseCandidate

LeaseCandidate defines a candidate for a Lease object. Candidates are
created such that coordinated leader election will pick the best leader
from the list of candidates.

## Details

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1alpha2LeaseCandidate$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL)
    x <- V1alpha2LeaseCandidate$from_list(list(...))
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

  [V1alpha2LeaseCandidateSpec](https://ian-flores.github.io/rk8s/reference/V1alpha2LeaseCandidateSpec.md).
  Required.
