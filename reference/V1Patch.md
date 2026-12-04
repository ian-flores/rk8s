# V1Patch

Patch is provided to give a concrete name and type to the Kubernetes
PATCH request body.

## Constructor


    V1Patch$new(value = NULL)
    x <- V1Patch$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `value`:

  The value as sent on the wire (a string, number or list).
