# V1PodAffinityTerm

Defines a set of pods (namely those matching the labelSelector relative
to the given namespace(s)) that this pod should be co-located (affinity)
or not co-located (anti-affinity) with, where co-located is defined as
running on a node whose value of the label with key \<topologyKey\>
matches that of any node on which a pod of the set of pods is running

## Constructor


    V1PodAffinityTerm$new(label_selector = NULL, match_label_keys = NULL,
      mismatch_label_keys = NULL, namespace_selector = NULL,
      namespaces = NULL, topology_key = NULL)
    x <- V1PodAffinityTerm$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `label_selector`:

  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).

- `match_label_keys`:

  List of strings.

- `mismatch_label_keys`:

  List of strings.

- `namespace_selector`:

  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).

- `namespaces`:

  List of strings.

- `topology_key`:

  String. Required.
