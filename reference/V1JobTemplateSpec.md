# V1JobTemplateSpec

JobTemplateSpec describes the data a Job should have when created from a
template

## Constructor


    V1JobTemplateSpec$new(metadata = NULL, spec = NULL)
    x <- V1JobTemplateSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `spec`:

  [V1JobSpec](https://ian-flores.github.io/rk8s/reference/V1JobSpec.md).
