# V1beta2DeviceTaintRuleStatus

DeviceTaintRuleStatus provides information about an on-going pod
eviction.

## Details

Added in Kubernetes 1.36; clusters on older releases don't serve it.

## Constructor


    V1beta2DeviceTaintRuleStatus$new(conditions = NULL)
    x <- V1beta2DeviceTaintRuleStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `conditions`:

  List of
  [V1Condition](https://ian-flores.github.io/rk8s/reference/V1Condition.md).
