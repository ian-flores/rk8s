# V1alpha1MutatingAdmissionPolicy

MutatingAdmissionPolicy describes the definition of an admission
mutation policy that mutates the object coming into admission chain.

## Details

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1alpha1MutatingAdmissionPolicy$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL)
    x <- V1alpha1MutatingAdmissionPolicy$from_list(list(...))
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

  [V1alpha1MutatingAdmissionPolicySpec](https://ian-flores.github.io/rk8s/reference/V1alpha1MutatingAdmissionPolicySpec.md).
