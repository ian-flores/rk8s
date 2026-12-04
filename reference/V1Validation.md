# V1Validation

Validation specifies the CEL expression which is used to apply the
validation.

## Details

Added in Kubernetes 1.30; clusters on older releases don't serve it.

## Constructor


    V1Validation$new(expression = NULL, message = NULL,
      message_expression = NULL, reason = NULL)
    x <- V1Validation$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `expression`:

  String. Required.

- `message`:

  String.

- `message_expression`:

  String.

- `reason`:

  String.
