# V1beta1DeviceDerivedAttribute

DeviceDerivedAttribute defines a derived attribute computed via CEL.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1beta1DeviceDerivedAttribute$new(expression = NULL, name = NULL)
    x <- V1beta1DeviceDerivedAttribute$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `expression`:

  String. Required.

- `name`:

  String. Required.
