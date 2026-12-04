# V1EnvVar

EnvVar represents an environment variable present in a Container.

## Constructor


    V1EnvVar$new(name = NULL, value = NULL, value_from = NULL)
    x <- V1EnvVar$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `name`:

  String. Required.

- `value`:

  String.

- `value_from`:

  [V1EnvVarSource](https://ian-flores.github.io/rk8s/reference/V1EnvVarSource.md).
