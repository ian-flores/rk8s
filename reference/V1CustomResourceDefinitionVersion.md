# V1CustomResourceDefinitionVersion

CustomResourceDefinitionVersion describes a version for CRD.

## Constructor


    V1CustomResourceDefinitionVersion$new(additional_printer_columns = NULL,
      deprecated = NULL, deprecation_warning = NULL, name = NULL,
      schema = NULL, selectable_fields = NULL, served = NULL,
      storage = NULL, subresources = NULL)
    x <- V1CustomResourceDefinitionVersion$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `additional_printer_columns`:

  List of
  [V1CustomResourceColumnDefinition](https://ian-flores.github.io/rk8s/reference/V1CustomResourceColumnDefinition.md).

- `deprecated`:

  Logical.

- `deprecation_warning`:

  String.

- `name`:

  String. Required.

- `schema`:

  [V1CustomResourceValidation](https://ian-flores.github.io/rk8s/reference/V1CustomResourceValidation.md).

- `selectable_fields`:

  List of
  [V1SelectableField](https://ian-flores.github.io/rk8s/reference/V1SelectableField.md).

- `served`:

  Logical. Required.

- `storage`:

  Logical. Required.

- `subresources`:

  [V1CustomResourceSubresources](https://ian-flores.github.io/rk8s/reference/V1CustomResourceSubresources.md).
