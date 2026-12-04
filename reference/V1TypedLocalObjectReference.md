# V1TypedLocalObjectReference

TypedLocalObjectReference contains enough information to let you locate
the typed referenced object inside the same namespace.

## Constructor


    V1TypedLocalObjectReference$new(api_group = NULL, kind = NULL,
      name = NULL)
    x <- V1TypedLocalObjectReference$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_group`:

  String.

- `kind`:

  String. Required.

- `name`:

  String. Required.
