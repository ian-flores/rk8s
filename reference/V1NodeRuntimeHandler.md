# V1NodeRuntimeHandler

NodeRuntimeHandler is a set of runtime handler information.

## Details

Added in Kubernetes 1.30; clusters on older releases don't serve it.

## Constructor


    V1NodeRuntimeHandler$new(features = NULL, name = NULL)
    x <- V1NodeRuntimeHandler$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `features`:

  [V1NodeRuntimeHandlerFeatures](https://ian-flores.github.io/rk8s/reference/V1NodeRuntimeHandlerFeatures.md).

- `name`:

  String.
