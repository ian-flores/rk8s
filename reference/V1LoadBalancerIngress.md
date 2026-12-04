# V1LoadBalancerIngress

LoadBalancerIngress represents the status of a load-balancer ingress
point: traffic intended for the service should be sent to an ingress
point.

## Constructor


    V1LoadBalancerIngress$new(hostname = NULL, ip = NULL, ip_mode = NULL,
      ports = NULL)
    x <- V1LoadBalancerIngress$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `hostname`:

  String.

- `ip`:

  String.

- `ip_mode`:

  String.

- `ports`:

  List of
  [V1PortStatus](https://ian-flores.github.io/rk8s/reference/V1PortStatus.md).
