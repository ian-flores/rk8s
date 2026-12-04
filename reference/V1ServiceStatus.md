# V1ServiceStatus

ServiceStatus represents the current status of a service.

## Constructor


    V1ServiceStatus$new(conditions = NULL, load_balancer = NULL)
    x <- V1ServiceStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `conditions`:

  List of
  [V1Condition](https://ian-flores.github.io/rk8s/reference/V1Condition.md).

- `load_balancer`:

  [V1LoadBalancerStatus](https://ian-flores.github.io/rk8s/reference/V1LoadBalancerStatus.md).
