# V1alpha1MutatingAdmissionPolicyBindingList

MutatingAdmissionPolicyBindingList is a list of
MutatingAdmissionPolicyBinding.

## Details

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1alpha1MutatingAdmissionPolicyBindingList$new(api_version = NULL,
      items = NULL, kind = NULL, metadata = NULL)
    x <- V1alpha1MutatingAdmissionPolicyBindingList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1alpha1MutatingAdmissionPolicyBinding](https://ian-flores.github.io/rk8s/reference/V1alpha1MutatingAdmissionPolicyBinding.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
