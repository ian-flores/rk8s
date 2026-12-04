# V1Affinity

Affinity is a group of affinity scheduling rules.

## Constructor


    V1Affinity$new(node_affinity = NULL, pod_affinity = NULL,
      pod_anti_affinity = NULL)
    x <- V1Affinity$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `node_affinity`:

  [V1NodeAffinity](https://ian-flores.github.io/rk8s/reference/V1NodeAffinity.md).

- `pod_affinity`:

  [V1PodAffinity](https://ian-flores.github.io/rk8s/reference/V1PodAffinity.md).

- `pod_anti_affinity`:

  [V1PodAntiAffinity](https://ian-flores.github.io/rk8s/reference/V1PodAntiAffinity.md).
