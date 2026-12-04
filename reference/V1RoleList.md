# V1RoleList

RoleList is a collection of Roles

## Constructor


    V1RoleList$new(api_version = NULL, items = NULL, kind = NULL,
      metadata = NULL)
    x <- V1RoleList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1Role](https://ian-flores.github.io/rk8s/reference/V1Role.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
