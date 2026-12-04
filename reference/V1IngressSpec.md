# V1IngressSpec

IngressSpec describes the Ingress the user wishes to exist.

## Constructor


    V1IngressSpec$new(default_backend = NULL, ingress_class_name = NULL,
      rules = NULL, tls = NULL)
    x <- V1IngressSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `default_backend`:

  [V1IngressBackend](https://ian-flores.github.io/rk8s/reference/V1IngressBackend.md).

- `ingress_class_name`:

  String.

- `rules`:

  List of
  [V1IngressRule](https://ian-flores.github.io/rk8s/reference/V1IngressRule.md).

- `tls`:

  List of
  [V1IngressTLS](https://ian-flores.github.io/rk8s/reference/V1IngressTLS.md).
