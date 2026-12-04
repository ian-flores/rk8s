# V1NetworkPolicySpec

NetworkPolicySpec provides the specification of a NetworkPolicy

## Constructor


    V1NetworkPolicySpec$new(egress = NULL, ingress = NULL,
      pod_selector = NULL, policy_types = NULL)
    x <- V1NetworkPolicySpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `egress`:

  List of
  [V1NetworkPolicyEgressRule](https://ian-flores.github.io/rk8s/reference/V1NetworkPolicyEgressRule.md).

- `ingress`:

  List of
  [V1NetworkPolicyIngressRule](https://ian-flores.github.io/rk8s/reference/V1NetworkPolicyIngressRule.md).

- `pod_selector`:

  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).

- `policy_types`:

  List of strings.
