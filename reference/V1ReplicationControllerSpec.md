# V1ReplicationControllerSpec

ReplicationControllerSpec is the specification of a replication
controller.

## Constructor


    V1ReplicationControllerSpec$new(min_ready_seconds = NULL,
      replicas = NULL, selector = NULL, template = NULL)
    x <- V1ReplicationControllerSpec$from_list(list(...))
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

  Named list of strings.

- `template`:

  [V1PodTemplateSpec](https://ian-flores.github.io/rk8s/reference/V1PodTemplateSpec.md).
