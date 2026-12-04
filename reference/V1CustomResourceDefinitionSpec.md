# V1CustomResourceDefinitionSpec

CustomResourceDefinitionSpec describes how a user wants their resource
to appear

## Constructor


    V1CustomResourceDefinitionSpec$new(conversion = NULL, group = NULL,
      names = NULL, preserve_unknown_fields = NULL, scope = NULL,
      versions = NULL)
    x <- V1CustomResourceDefinitionSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `conversion`:

  [V1CustomResourceConversion](https://ian-flores.github.io/rk8s/reference/V1CustomResourceConversion.md).

- `group`:

  String. Required.

- `names`:

  [V1CustomResourceDefinitionNames](https://ian-flores.github.io/rk8s/reference/V1CustomResourceDefinitionNames.md).
  Required.

- `preserve_unknown_fields`:

  Logical.

- `scope`:

  String. Required.

- `versions`:

  List of
  [V1CustomResourceDefinitionVersion](https://ian-flores.github.io/rk8s/reference/V1CustomResourceDefinitionVersion.md).
  Required.
