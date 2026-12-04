# V1TopologySelectorTerm

A topology selector term represents the result of label queries. A null
or empty topology selector term matches no objects. The requirements of
them are ANDed. It provides a subset of functionality as
NodeSelectorTerm. This is an alpha feature and may change in the future.

## Constructor


    V1TopologySelectorTerm$new(match_label_expressions = NULL)
    x <- V1TopologySelectorTerm$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `match_label_expressions`:

  List of
  [V1TopologySelectorLabelRequirement](https://ian-flores.github.io/rk8s/reference/V1TopologySelectorLabelRequirement.md).
