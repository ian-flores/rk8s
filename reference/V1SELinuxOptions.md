# V1SELinuxOptions

SELinuxOptions are the labels to be applied to the container

## Constructor


    V1SELinuxOptions$new(level = NULL, role = NULL, type = NULL,
      user = NULL)
    x <- V1SELinuxOptions$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `level`:

  String.

- `role`:

  String.

- `type`:

  String.

- `user`:

  String.
