# V1NodeRuntimeHandlerFeatures

NodeRuntimeHandlerFeatures is a set of features implemented by the
runtime handler.

## Details

Added in Kubernetes 1.30; clusters on older releases don't serve it.

## Constructor


    V1NodeRuntimeHandlerFeatures$new(recursive_read_only_mounts = NULL,
      user_namespaces = NULL)
    x <- V1NodeRuntimeHandlerFeatures$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `recursive_read_only_mounts`:

  Logical.

- `user_namespaces`:

  Logical.
