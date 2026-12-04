# V1FileKeySelector

FileKeySelector selects a key of the env file.

## Details

Added in Kubernetes 1.34; clusters on older releases don't serve it.

## Constructor


    V1FileKeySelector$new(key = NULL, optional = NULL, path = NULL,
      volume_name = NULL)
    x <- V1FileKeySelector$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `key`:

  String. Required.

- `optional`:

  Logical.

- `path`:

  String. Required.

- `volume_name`:

  String. Required.
