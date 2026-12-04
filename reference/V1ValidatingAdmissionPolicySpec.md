# V1ValidatingAdmissionPolicySpec

ValidatingAdmissionPolicySpec is the specification of the desired
behavior of the AdmissionPolicy.

## Details

Added in Kubernetes 1.30; clusters on older releases don't serve it.

## Constructor


    V1ValidatingAdmissionPolicySpec$new(audit_annotations = NULL,
      failure_policy = NULL, match_conditions = NULL,
      match_constraints = NULL, param_kind = NULL, validations = NULL,
      variables = NULL)
    x <- V1ValidatingAdmissionPolicySpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `audit_annotations`:

  List of
  [V1AuditAnnotation](https://ian-flores.github.io/rk8s/reference/V1AuditAnnotation.md).

- `failure_policy`:

  String.

- `match_conditions`:

  List of
  [V1MatchCondition](https://ian-flores.github.io/rk8s/reference/V1MatchCondition.md).

- `match_constraints`:

  [V1MatchResources](https://ian-flores.github.io/rk8s/reference/V1MatchResources.md).

- `param_kind`:

  [V1ParamKind](https://ian-flores.github.io/rk8s/reference/V1ParamKind.md).

- `validations`:

  List of
  [V1Validation](https://ian-flores.github.io/rk8s/reference/V1Validation.md).

- `variables`:

  List of
  [V1Variable](https://ian-flores.github.io/rk8s/reference/V1Variable.md).
