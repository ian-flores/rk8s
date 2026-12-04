# V1IngressTLS

IngressTLS describes the transport layer security associated with an
ingress.

## Constructor


    V1IngressTLS$new(hosts = NULL, secret_name = NULL)
    x <- V1IngressTLS$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `hosts`:

  List of strings.

- `secret_name`:

  String.
