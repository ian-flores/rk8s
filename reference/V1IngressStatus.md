# V1IngressStatus

IngressStatus describe the current state of the Ingress.

## Constructor


    V1IngressStatus$new(load_balancer = NULL)
    x <- V1IngressStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `load_balancer`:

  [V1IngressLoadBalancerStatus](https://ian-flores.github.io/rk8s/reference/V1IngressLoadBalancerStatus.md).
