# V1DeviceTaintRule

DeviceTaintRule adds one taint to all devices which match the selector.
This has the same effect as if the taint was specified directly in the
ResourceSlice by the DRA driver.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1DeviceTaintRule$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL, status = NULL)
    x <- V1DeviceTaintRule$from_list(list(...))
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

  [V1DeviceTaintRuleSpec](https://ian-flores.github.io/rk8s/reference/V1DeviceTaintRuleSpec.md).
  Required.

- `status`:

  [V1DeviceTaintRuleStatus](https://ian-flores.github.io/rk8s/reference/V1DeviceTaintRuleStatus.md).
