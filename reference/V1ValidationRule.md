# V1ValidationRule

ValidationRule describes a validation rule written in the CEL expression
language.

## Constructor


    V1ValidationRule$new(field_path = NULL, message = NULL,
      message_expression = NULL, optional_old_self = NULL, reason = NULL,
      rule = NULL)
    x <- V1ValidationRule$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `field_path`:

  String.

- `message`:

  String.

- `message_expression`:

  String.

- `optional_old_self`:

  Logical.

- `reason`:

  String.

- `rule`:

  String. Required.
