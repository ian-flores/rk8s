# V1MutatingAdmissionPolicySpec

MutatingAdmissionPolicySpec defines the desired behavior of the
admission policy.

## Details

Added in Kubernetes 1.36; clusters on older releases don't serve it.

## Constructor


    V1MutatingAdmissionPolicySpec$new(failure_policy = NULL,
      match_conditions = NULL, match_constraints = NULL, mutations = NULL,
      param_kind = NULL, reinvocation_policy = NULL, variables = NULL)
    x <- V1MutatingAdmissionPolicySpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `failure_policy`:

  String.

- `match_conditions`:

  List of
  [V1MatchCondition](https://ian-flores.github.io/rk8s/reference/V1MatchCondition.md).

- `match_constraints`:

  [V1MatchResources](https://ian-flores.github.io/rk8s/reference/V1MatchResources.md).

- `mutations`:

  List of
  [V1Mutation](https://ian-flores.github.io/rk8s/reference/V1Mutation.md).

- `param_kind`:

  [V1ParamKind](https://ian-flores.github.io/rk8s/reference/V1ParamKind.md).

- `reinvocation_policy`:

  String.

- `variables`:

  List of
  [V1Variable](https://ian-flores.github.io/rk8s/reference/V1Variable.md).
