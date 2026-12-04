# V1HTTPHeader

HTTPHeader describes a custom header to be used in HTTP probes

## Constructor


    V1HTTPHeader$new(name = NULL, value = NULL)
    x <- V1HTTPHeader$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `name`:

  String. Required.

- `value`:

  String. Required.
