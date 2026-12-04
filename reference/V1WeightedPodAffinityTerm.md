# V1WeightedPodAffinityTerm

The weights of all of the matched WeightedPodAffinityTerm fields are
added per-node to find the most preferred node(s)

## Constructor


    V1WeightedPodAffinityTerm$new(pod_affinity_term = NULL, weight = NULL)
    x <- V1WeightedPodAffinityTerm$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `pod_affinity_term`:

  [V1PodAffinityTerm](https://ian-flores.github.io/rk8s/reference/V1PodAffinityTerm.md).
  Required.

- `weight`:

  Integer. Required.
