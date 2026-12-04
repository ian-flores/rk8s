# V1NodeSelectorTerm

A null or empty node selector term matches no objects. The requirements
of them are ANDed. The TopologySelectorTerm type implements a subset of
the NodeSelectorTerm.

## Constructor


    V1NodeSelectorTerm$new(match_expressions = NULL, match_fields = NULL)
    x <- V1NodeSelectorTerm$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `match_expressions`:

  List of
  [V1NodeSelectorRequirement](https://ian-flores.github.io/rk8s/reference/V1NodeSelectorRequirement.md).

- `match_fields`:

  List of
  [V1NodeSelectorRequirement](https://ian-flores.github.io/rk8s/reference/V1NodeSelectorRequirement.md).
