# V1IngressRule

IngressRule represents the rules mapping the paths under a specified
host to the related backend services. Incoming requests are first
evaluated for a host match, then routed to the backend associated with
the matching IngressRuleValue.

## Constructor


    V1IngressRule$new(host = NULL, http = NULL)
    x <- V1IngressRule$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `host`:

  String.

- `http`:

  [V1HTTPIngressRuleValue](https://ian-flores.github.io/rk8s/reference/V1HTTPIngressRuleValue.md).
