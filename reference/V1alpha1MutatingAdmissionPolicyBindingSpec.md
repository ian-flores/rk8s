# V1alpha1MutatingAdmissionPolicyBindingSpec

MutatingAdmissionPolicyBindingSpec is the specification of the
MutatingAdmissionPolicyBinding.

## Details

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1alpha1MutatingAdmissionPolicyBindingSpec$new(match_resources = NULL,
      param_ref = NULL, policy_name = NULL)
    x <- V1alpha1MutatingAdmissionPolicyBindingSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `match_resources`:

  [V1alpha1MatchResources](https://ian-flores.github.io/rk8s/reference/V1alpha1MatchResources.md).

- `param_ref`:

  [V1alpha1ParamRef](https://ian-flores.github.io/rk8s/reference/V1alpha1ParamRef.md).

- `policy_name`:

  String.
