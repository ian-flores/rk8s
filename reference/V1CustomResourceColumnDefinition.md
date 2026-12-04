# V1CustomResourceColumnDefinition

CustomResourceColumnDefinition specifies a column for server side
printing.

## Constructor


    V1CustomResourceColumnDefinition$new(description = NULL, format = NULL,
      json_path = NULL, name = NULL, priority = NULL, type = NULL)
    x <- V1CustomResourceColumnDefinition$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `description`:

  String.

- `format`:

  String.

- `json_path`:

  String. Required.

- `name`:

  String. Required.

- `priority`:

  Integer.

- `type`:

  String. Required.
