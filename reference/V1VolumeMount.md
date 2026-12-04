# V1VolumeMount

VolumeMount describes a mounting of a Volume within a container.

## Constructor


    V1VolumeMount$new(bind_mount_options = NULL, mount_path = NULL,
      mount_propagation = NULL, name = NULL, read_only = NULL,
      recursive_read_only = NULL, sub_path = NULL, sub_path_expr = NULL)
    x <- V1VolumeMount$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `bind_mount_options`:

  List of strings.

- `mount_path`:

  String. Required.

- `mount_propagation`:

  String.

- `name`:

  String. Required.

- `read_only`:

  Logical.

- `recursive_read_only`:

  String.

- `sub_path`:

  String.

- `sub_path_expr`:

  String.
