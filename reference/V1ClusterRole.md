# V1ClusterRole

ClusterRole is a cluster level, logical grouping of PolicyRules that can
be referenced as a unit by a RoleBinding or ClusterRoleBinding.

## Constructor


    V1ClusterRole$new(aggregation_rule = NULL, api_version = NULL,
      kind = NULL, metadata = NULL, rules = NULL)
    x <- V1ClusterRole$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `aggregation_rule`:

  [V1AggregationRule](https://ian-flores.github.io/rk8s/reference/V1AggregationRule.md).

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `rules`:

  List of
  [V1PolicyRule](https://ian-flores.github.io/rk8s/reference/V1PolicyRule.md).
