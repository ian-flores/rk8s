# V1ValidatingAdmissionPolicyBinding

ValidatingAdmissionPolicyBinding binds the ValidatingAdmissionPolicy
with paramerized resources. ValidatingAdmissionPolicyBinding and
parameter CRDs together define how cluster administrators configure
policies for clusters.

## Details

For a given admission request, each binding will cause its policy to be
evaluated N times, where N is 1 for policies/bindings that don't use
params, otherwise N is the number of parameters selected by the binding.

The CEL expressions of a policy must have a computed CEL cost below the
maximum CEL budget. Each evaluation of the policy is given an
independent CEL cost budget. Adding/removing policies, bindings, or
params can not affect whether a given (policy, binding, param)
combination is within its own CEL budget.

Added in Kubernetes 1.30; clusters on older releases don't serve it.

## Constructor


    V1ValidatingAdmissionPolicyBinding$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL)
    x <- V1ValidatingAdmissionPolicyBinding$from_list(list(...))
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

  [V1ValidatingAdmissionPolicyBindingSpec](https://ian-flores.github.io/rk8s/reference/V1ValidatingAdmissionPolicyBindingSpec.md).
  Required.
