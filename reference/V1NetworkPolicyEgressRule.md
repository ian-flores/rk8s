# V1NetworkPolicyEgressRule

NetworkPolicyEgressRule describes a particular set of traffic that is
allowed out of pods matched by a NetworkPolicySpec's podSelector. The
traffic must match both ports and to. This type is beta-level in 1.8

## Constructor


    V1NetworkPolicyEgressRule$new(ports = NULL, to = NULL)
    x <- V1NetworkPolicyEgressRule$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `ports`:

  List of
  [V1NetworkPolicyPort](https://ian-flores.github.io/rk8s/reference/V1NetworkPolicyPort.md).

- `to`:

  List of
  [V1NetworkPolicyPeer](https://ian-flores.github.io/rk8s/reference/V1NetworkPolicyPeer.md).
