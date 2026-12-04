# V1beta1CELDeviceSelector

CELDeviceSelector contains a CEL expression for selecting a device.

## Details

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1beta1CELDeviceSelector$new(expression = NULL)
    x <- V1beta1CELDeviceSelector$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `expression`:

  String. Required.
