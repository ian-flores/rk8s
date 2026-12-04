# V1beta2DeviceTaintRuleSpec

DeviceTaintRuleSpec specifies the selector and one taint.

## Details

Added in Kubernetes 1.36; clusters on older releases don't serve it.

## Constructor


    V1beta2DeviceTaintRuleSpec$new(device_selector = NULL, taint = NULL)
    x <- V1beta2DeviceTaintRuleSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `device_selector`:

  [V1beta2DeviceTaintSelector](https://ian-flores.github.io/rk8s/reference/V1beta2DeviceTaintSelector.md).

- `taint`:

  [V1beta2DeviceTaint](https://ian-flores.github.io/rk8s/reference/V1beta2DeviceTaint.md).
  Required.
