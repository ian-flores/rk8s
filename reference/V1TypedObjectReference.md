# V1TypedObjectReference

TypedObjectReference contains enough information to let you locate the
typed referenced object

## Constructor


    V1TypedObjectReference$new(api_group = NULL, kind = NULL, name = NULL,
      namespace = NULL)
    x <- V1TypedObjectReference$from_list(list(...))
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

- `namespace`:

  String.
