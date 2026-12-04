# V1CustomResourceDefinitionNames

CustomResourceDefinitionNames indicates the names to serve this
CustomResourceDefinition

## Constructor


    V1CustomResourceDefinitionNames$new(categories = NULL, kind = NULL,
      list_kind = NULL, plural = NULL, short_names = NULL, singular = NULL)
    x <- V1CustomResourceDefinitionNames$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `categories`:

  List of strings.

- `kind`:

  String. Required.

- `list_kind`:

  String.

- `plural`:

  String. Required.

- `short_names`:

  List of strings.

- `singular`:

  String.
