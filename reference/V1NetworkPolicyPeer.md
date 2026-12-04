# V1NetworkPolicyPeer

NetworkPolicyPeer describes a peer to allow traffic to/from. Only
certain combinations of fields are allowed

## Constructor


    V1NetworkPolicyPeer$new(ip_block = NULL, namespace_selector = NULL,
      pod_selector = NULL)
    x <- V1NetworkPolicyPeer$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `ip_block`:

  [V1IPBlock](https://ian-flores.github.io/rk8s/reference/V1IPBlock.md).

- `namespace_selector`:

  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).

- `pod_selector`:

  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).
