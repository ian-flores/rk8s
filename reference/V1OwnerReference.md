# V1OwnerReference

OwnerReference contains enough information to let you identify an owning
object. An owning object must be in the same namespace as the dependent,
or be cluster-scoped, so there is no namespace field.

## Constructor


    V1OwnerReference$new(api_version = NULL, block_owner_deletion = NULL,
      controller = NULL, kind = NULL, name = NULL, uid = NULL)
    x <- V1OwnerReference$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String. Required.

- `block_owner_deletion`:

  Logical.

- `controller`:

  Logical.

- `kind`:

  String. Required.

- `name`:

  String. Required.

- `uid`:

  String. Required.
