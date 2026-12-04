# V1TypeChecking

TypeChecking contains results of type checking the expressions in the
ValidatingAdmissionPolicy

## Details

Added in Kubernetes 1.30; clusters on older releases don't serve it.

## Constructor


    V1TypeChecking$new(expression_warnings = NULL)
    x <- V1TypeChecking$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `expression_warnings`:

  List of
  [V1ExpressionWarning](https://ian-flores.github.io/rk8s/reference/V1ExpressionWarning.md).
