# V1NetworkPolicyList

NetworkPolicyList is a list of NetworkPolicy objects.

## Constructor


    V1NetworkPolicyList$new(api_version = NULL, items = NULL, kind = NULL,
      metadata = NULL)
    x <- V1NetworkPolicyList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1NetworkPolicy](https://ian-flores.github.io/rk8s/reference/V1NetworkPolicy.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
