# V1Preconditions

Preconditions must be fulfilled before an operation (update, delete,
etc.) is carried out.

## Constructor


    V1Preconditions$new(resource_version = NULL, uid = NULL)
    x <- V1Preconditions$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `resource_version`:

  String.

- `uid`:

  String.
