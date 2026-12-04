# V1NetworkPolicyIngressRule

NetworkPolicyIngressRule describes a particular set of traffic that is
allowed to the pods matched by a NetworkPolicySpec's podSelector. The
traffic must match both ports and from.

## Constructor


    V1NetworkPolicyIngressRule$new(from = NULL, ports = NULL)
    x <- V1NetworkPolicyIngressRule$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `from`:

  List of
  [V1NetworkPolicyPeer](https://ian-flores.github.io/rk8s/reference/V1NetworkPolicyPeer.md).

- `ports`:

  List of
  [V1NetworkPolicyPort](https://ian-flores.github.io/rk8s/reference/V1NetworkPolicyPort.md).
