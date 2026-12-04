# V1ValidatingAdmissionPolicy

ValidatingAdmissionPolicy describes the definition of an admission
validation policy that accepts or rejects an object without changing it.

## Details

Added in Kubernetes 1.30; clusters on older releases don't serve it.

## Constructor


    V1ValidatingAdmissionPolicy$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL, status = NULL)
    x <- V1ValidatingAdmissionPolicy$from_list(list(...))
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

  [V1ValidatingAdmissionPolicySpec](https://ian-flores.github.io/rk8s/reference/V1ValidatingAdmissionPolicySpec.md).

- `status`:

  [V1ValidatingAdmissionPolicyStatus](https://ian-flores.github.io/rk8s/reference/V1ValidatingAdmissionPolicyStatus.md).
