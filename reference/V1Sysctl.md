# V1Sysctl

Sysctl defines a kernel parameter to be set

## Constructor


    V1Sysctl$new(name = NULL, value = NULL)
    x <- V1Sysctl$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `name`:

  String. Required.

- `value`:

  String. Required.
