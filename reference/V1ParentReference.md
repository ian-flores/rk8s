# V1ParentReference

ParentReference describes a reference to a parent object.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1ParentReference$new(group = NULL, name = NULL, namespace = NULL,
      resource = NULL)
    x <- V1ParentReference$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `group`:

  String.

- `name`:

  String. Required.

- `namespace`:

  String.

- `resource`:

  String. Required.
