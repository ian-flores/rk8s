# V1AggregationRule

AggregationRule describes how to locate ClusterRoles to aggregate into
the ClusterRole

## Constructor


    V1AggregationRule$new(cluster_role_selectors = NULL)
    x <- V1AggregationRule$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `cluster_role_selectors`:

  List of
  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).
