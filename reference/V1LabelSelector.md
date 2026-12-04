# V1LabelSelector

A label selector is a label query over a set of resources. The result of
matchLabels and matchExpressions are ANDed. An empty label selector
matches all objects. A null label selector matches no objects.

## Constructor


    V1LabelSelector$new(match_expressions = NULL, match_labels = NULL)
    x <- V1LabelSelector$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `match_expressions`:

  List of
  [V1LabelSelectorRequirement](https://ian-flores.github.io/rk8s/reference/V1LabelSelectorRequirement.md).

- `match_labels`:

  Named list of strings.
