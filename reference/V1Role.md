# V1Role

Role is a namespaced, logical grouping of PolicyRules that can be
referenced as a unit by a RoleBinding.

## Constructor


    V1Role$new(api_version = NULL, kind = NULL, metadata = NULL,
      rules = NULL)
    x <- V1Role$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `rules`:

  List of
  [V1PolicyRule](https://ian-flores.github.io/rk8s/reference/V1PolicyRule.md).
