# V1beta1MutatingAdmissionPolicy

MutatingAdmissionPolicy describes the definition of an admission
mutation policy that mutates the object coming into admission chain.

## Details

Added in Kubernetes 1.34; clusters on older releases don't serve it.

## Constructor


    V1beta1MutatingAdmissionPolicy$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL)
    x <- V1beta1MutatingAdmissionPolicy$from_list(list(...))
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

  [V1beta1MutatingAdmissionPolicySpec](https://ian-flores.github.io/rk8s/reference/V1beta1MutatingAdmissionPolicySpec.md).
