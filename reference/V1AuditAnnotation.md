# V1AuditAnnotation

AuditAnnotation describes how to produce an audit annotation for an API
request.

## Details

Added in Kubernetes 1.30; clusters on older releases don't serve it.

## Constructor


    V1AuditAnnotation$new(key = NULL, value_expression = NULL)
    x <- V1AuditAnnotation$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `key`:

  String. Required.

- `value_expression`:

  String. Required.
