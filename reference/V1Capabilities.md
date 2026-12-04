# V1Capabilities

Adds and removes POSIX capabilities from running containers.

## Constructor


    V1Capabilities$new(add = NULL, drop = NULL)
    x <- V1Capabilities$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `add`:

  List of strings.

- `drop`:

  List of strings.
