# V1beta1MutatingAdmissionPolicyList

MutatingAdmissionPolicyList is a list of MutatingAdmissionPolicy.

## Details

Added in Kubernetes 1.34; clusters on older releases don't serve it.

## Constructor


    V1beta1MutatingAdmissionPolicyList$new(api_version = NULL, items = NULL,
      kind = NULL, metadata = NULL)
    x <- V1beta1MutatingAdmissionPolicyList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1beta1MutatingAdmissionPolicy](https://ian-flores.github.io/rk8s/reference/V1beta1MutatingAdmissionPolicy.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
