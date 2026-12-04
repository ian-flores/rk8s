# V1ValidatingAdmissionPolicyBindingSpec

ValidatingAdmissionPolicyBindingSpec is the specification of the
ValidatingAdmissionPolicyBinding.

## Details

Added in Kubernetes 1.30; clusters on older releases don't serve it.

## Constructor


    V1ValidatingAdmissionPolicyBindingSpec$new(match_resources = NULL,
      param_ref = NULL, policy_name = NULL, validation_actions = NULL)
    x <- V1ValidatingAdmissionPolicyBindingSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `match_resources`:

  [V1MatchResources](https://ian-flores.github.io/rk8s/reference/V1MatchResources.md).

- `param_ref`:

  [V1ParamRef](https://ian-flores.github.io/rk8s/reference/V1ParamRef.md).

- `policy_name`:

  String. Required.

- `validation_actions`:

  List of strings. Required.
