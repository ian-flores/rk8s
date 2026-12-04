# V1PodTemplateSpec

PodTemplateSpec describes the data a pod should have when created from a
template

## Constructor


    V1PodTemplateSpec$new(metadata = NULL, spec = NULL)
    x <- V1PodTemplateSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `spec`:

  [V1PodSpec](https://ian-flores.github.io/rk8s/reference/V1PodSpec.md).
