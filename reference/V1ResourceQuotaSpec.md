# V1ResourceQuotaSpec

ResourceQuotaSpec defines the desired hard limits to enforce for Quota.

## Constructor


    V1ResourceQuotaSpec$new(hard = NULL, scope_selector = NULL,
      scopes = NULL)
    x <- V1ResourceQuotaSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `hard`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `scope_selector`:

  [V1ScopeSelector](https://ian-flores.github.io/rk8s/reference/V1ScopeSelector.md).

- `scopes`:

  List of strings.
