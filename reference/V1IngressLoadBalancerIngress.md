# V1IngressLoadBalancerIngress

IngressLoadBalancerIngress represents the status of a load-balancer
ingress point.

## Constructor


    V1IngressLoadBalancerIngress$new(hostname = NULL, ip = NULL,
      ports = NULL)
    x <- V1IngressLoadBalancerIngress$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `hostname`:

  String.

- `ip`:

  String.

- `ports`:

  List of
  [V1IngressPortStatus](https://ian-flores.github.io/rk8s/reference/V1IngressPortStatus.md).
