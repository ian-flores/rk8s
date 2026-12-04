# RbacV1Subject

Subject contains a reference to the object or user identities a role
binding applies to. This can either hold a direct API object reference,
or a value for non-objects such as user and group names.

## Constructor


    RbacV1Subject$new(api_group = NULL, kind = NULL, name = NULL,
      namespace = NULL)
    x <- RbacV1Subject$from_list(list(...))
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
