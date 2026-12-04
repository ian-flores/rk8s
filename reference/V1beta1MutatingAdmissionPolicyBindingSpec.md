# V1beta1MutatingAdmissionPolicyBindingSpec

MutatingAdmissionPolicyBindingSpec is the specification of the
MutatingAdmissionPolicyBinding.

## Details

Added in Kubernetes 1.34; clusters on older releases don't serve it.

## Constructor


    V1beta1MutatingAdmissionPolicyBindingSpec$new(match_resources = NULL,
      param_ref = NULL, policy_name = NULL)
    x <- V1beta1MutatingAdmissionPolicyBindingSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `match_resources`:

  [V1beta1MatchResources](https://ian-flores.github.io/rk8s/reference/V1beta1MatchResources.md).

- `param_ref`:

  [V1beta1ParamRef](https://ian-flores.github.io/rk8s/reference/V1beta1ParamRef.md).

- `policy_name`:

  String.
