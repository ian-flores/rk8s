# V1IngressClassSpec

IngressClassSpec provides information about the class of an Ingress.

## Constructor


    V1IngressClassSpec$new(controller = NULL, parameters = NULL)
    x <- V1IngressClassSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `controller`:

  String.

- `parameters`:

  [V1IngressClassParametersReference](https://ian-flores.github.io/rk8s/reference/V1IngressClassParametersReference.md).
