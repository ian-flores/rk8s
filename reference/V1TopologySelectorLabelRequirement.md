# V1TopologySelectorLabelRequirement

A topology selector requirement is a selector that matches given label.
This is an alpha feature and may change in the future.

## Constructor


    V1TopologySelectorLabelRequirement$new(key = NULL, values = NULL)
    x <- V1TopologySelectorLabelRequirement$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `key`:

  String. Required.

- `values`:

  List of strings. Required.
