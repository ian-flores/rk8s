# V1FieldSelectorRequirement

FieldSelectorRequirement is a selector that contains values, a key, and
an operator that relates the key and values.

## Details

Added in Kubernetes 1.31; clusters on older releases don't serve it.

## Constructor


    V1FieldSelectorRequirement$new(key = NULL, operator = NULL,
      values = NULL)
    x <- V1FieldSelectorRequirement$from_list(list(...))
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
