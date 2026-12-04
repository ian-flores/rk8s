# V1ReplicaSetSpec

ReplicaSetSpec is the specification of a ReplicaSet.

## Constructor


    V1ReplicaSetSpec$new(min_ready_seconds = NULL, replicas = NULL,
      selector = NULL, template = NULL)
    x <- V1ReplicaSetSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `min_ready_seconds`:

  Integer.

- `replicas`:

  Integer.

- `selector`:

  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).
  Required.

- `template`:

  [V1PodTemplateSpec](https://ian-flores.github.io/rk8s/reference/V1PodTemplateSpec.md).
