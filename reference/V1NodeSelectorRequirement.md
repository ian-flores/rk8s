# V1NodeSelectorRequirement

A node selector requirement is a selector that contains values, a key,
and an operator that relates the key and values.

## Constructor


    V1NodeSelectorRequirement$new(key = NULL, operator = NULL,
      values = NULL)
    x <- V1NodeSelectorRequirement$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `key`:

  String. Required.

- `operator`:

  String. Required.

- `values`:

  List of strings.
