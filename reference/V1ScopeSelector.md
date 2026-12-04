# V1ScopeSelector

A scope selector represents the AND of the selectors represented by the
scoped-resource selector requirements.

## Constructor


    V1ScopeSelector$new(match_expressions = NULL)
    x <- V1ScopeSelector$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `match_expressions`:

  List of
  [V1ScopedResourceSelectorRequirement](https://ian-flores.github.io/rk8s/reference/V1ScopedResourceSelectorRequirement.md).
