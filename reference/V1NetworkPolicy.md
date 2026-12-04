# V1NetworkPolicy

NetworkPolicy describes what network traffic is allowed for a set of
Pods

## Constructor


    V1NetworkPolicy$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL)
    x <- V1NetworkPolicy$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `spec`:

  [V1NetworkPolicySpec](https://ian-flores.github.io/rk8s/reference/V1NetworkPolicySpec.md).
