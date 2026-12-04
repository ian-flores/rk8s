# V1DeviceTaintRuleSpec

DeviceTaintRuleSpec specifies the selector and one taint.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1DeviceTaintRuleSpec$new(device_selector = NULL, taint = NULL)
    x <- V1DeviceTaintRuleSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `device_selector`:

  [V1DeviceTaintSelector](https://ian-flores.github.io/rk8s/reference/V1DeviceTaintSelector.md).

- `taint`:

  [V1DeviceTaint](https://ian-flores.github.io/rk8s/reference/V1DeviceTaint.md).
  Required.
