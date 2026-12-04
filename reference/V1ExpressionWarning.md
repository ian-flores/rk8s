# V1ExpressionWarning

ExpressionWarning is a warning information that targets a specific
expression.

## Details

Added in Kubernetes 1.30; clusters on older releases don't serve it.

## Constructor


    V1ExpressionWarning$new(field_ref = NULL, warning = NULL)
    x <- V1ExpressionWarning$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `field_ref`:

  String. Required.

- `warning`:

  String. Required.
