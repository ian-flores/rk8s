# V1ScopedResourceSelectorRequirement

A scoped-resource selector requirement is a selector that contains
values, a scope name, and an operator that relates the scope name and
values.

## Constructor


    V1ScopedResourceSelectorRequirement$new(operator = NULL,
      scope_name = NULL, values = NULL)
    x <- V1ScopedResourceSelectorRequirement$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `operator`:

  String. Required.

- `scope_name`:

  String. Required.

- `values`:

  List of strings.
