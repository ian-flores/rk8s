# V1ValidatingAdmissionPolicyStatus

ValidatingAdmissionPolicyStatus represents the status of an admission
validation policy.

## Details

Added in Kubernetes 1.30; clusters on older releases don't serve it.

## Constructor


    V1ValidatingAdmissionPolicyStatus$new(conditions = NULL,
      observed_generation = NULL, type_checking = NULL)
    x <- V1ValidatingAdmissionPolicyStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `conditions`:

  List of
  [V1Condition](https://ian-flores.github.io/rk8s/reference/V1Condition.md).

- `observed_generation`:

  Integer.

- `type_checking`:

  [V1TypeChecking](https://ian-flores.github.io/rk8s/reference/V1TypeChecking.md).
