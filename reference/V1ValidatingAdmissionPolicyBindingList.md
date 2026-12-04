# V1ValidatingAdmissionPolicyBindingList

ValidatingAdmissionPolicyBindingList is a list of
ValidatingAdmissionPolicyBinding.

## Details

Added in Kubernetes 1.30; clusters on older releases don't serve it.

## Constructor


    V1ValidatingAdmissionPolicyBindingList$new(api_version = NULL,
      items = NULL, kind = NULL, metadata = NULL)
    x <- V1ValidatingAdmissionPolicyBindingList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1ValidatingAdmissionPolicyBinding](https://ian-flores.github.io/rk8s/reference/V1ValidatingAdmissionPolicyBinding.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
