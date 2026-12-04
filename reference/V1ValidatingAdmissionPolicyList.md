# V1ValidatingAdmissionPolicyList

ValidatingAdmissionPolicyList is a list of ValidatingAdmissionPolicy.

## Details

Added in Kubernetes 1.30; clusters on older releases don't serve it.

## Constructor


    V1ValidatingAdmissionPolicyList$new(api_version = NULL, items = NULL,
      kind = NULL, metadata = NULL)
    x <- V1ValidatingAdmissionPolicyList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1ValidatingAdmissionPolicy](https://ian-flores.github.io/rk8s/reference/V1ValidatingAdmissionPolicy.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
