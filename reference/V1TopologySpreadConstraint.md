# V1TopologySpreadConstraint

TopologySpreadConstraint specifies how to spread matching pods among the
given topology.

## Constructor


    V1TopologySpreadConstraint$new(label_selector = NULL,
      match_label_keys = NULL, max_skew = NULL, min_domains = NULL,
      node_affinity_policy = NULL, node_taints_policy = NULL,
      topology_key = NULL, when_unsatisfiable = NULL)
    x <- V1TopologySpreadConstraint$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `label_selector`:

  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).

- `match_label_keys`:

  List of strings.

- `max_skew`:

  Integer. Required.

- `min_domains`:

  Integer.

- `node_affinity_policy`:

  String.

- `node_taints_policy`:

  String.

- `topology_key`:

  String. Required.

- `when_unsatisfiable`:

  String. Required.
