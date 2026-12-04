# V1ObjectReference

ObjectReference contains enough information to let you inspect or modify
the referred object.

## Constructor


    V1ObjectReference$new(api_version = NULL, field_path = NULL,
      kind = NULL, name = NULL, namespace = NULL, resource_version = NULL,
      uid = NULL)
    x <- V1ObjectReference$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `field_path`:

  String.

- `kind`:

  String.

- `name`:

  String.

- `namespace`:

  String.

- `resource_version`:

  String.

- `uid`:

  String.
