# V1NodeSelector

A node selector represents the union of the results of one or more label
queries over a set of nodes; that is, it represents the OR of the
selectors represented by the node selector terms.

## Constructor


    V1NodeSelector$new(node_selector_terms = NULL)
    x <- V1NodeSelector$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `node_selector_terms`:

  List of
  [V1NodeSelectorTerm](https://ian-flores.github.io/rk8s/reference/V1NodeSelectorTerm.md).
  Required.
