# V1alpha3DeviceTaintRuleSpec

DeviceTaintRuleSpec specifies the selector and one taint.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1alpha3DeviceTaintRuleSpec$new(device_selector = NULL, taint = NULL)
    x <- V1alpha3DeviceTaintRuleSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `device_selector`:

  [V1alpha3DeviceTaintSelector](https://ian-flores.github.io/rk8s/reference/V1alpha3DeviceTaintSelector.md).

- `taint`:

  [V1alpha3DeviceTaint](https://ian-flores.github.io/rk8s/reference/V1alpha3DeviceTaint.md).
  Required.
