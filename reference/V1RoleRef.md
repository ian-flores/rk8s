# V1RoleRef

RoleRef contains information that points to the role being used

## Constructor


    V1RoleRef$new(api_group = NULL, kind = NULL, name = NULL)
    x <- V1RoleRef$from_list(list(...))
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
