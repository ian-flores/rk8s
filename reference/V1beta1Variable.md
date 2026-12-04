# V1beta1Variable

Variable is the definition of a variable that is used for composition. A
variable is defined as a named expression.

## Details

Added in Kubernetes 1.28; clusters on older releases don't serve it.

## Constructor


    V1beta1Variable$new(expression = NULL, name = NULL)
    x <- V1beta1Variable$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `expression`:

  String. Required.

- `name`:

  String. Required.
