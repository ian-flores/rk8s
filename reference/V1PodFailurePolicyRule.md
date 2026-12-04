# V1PodFailurePolicyRule

PodFailurePolicyRule describes how a pod failure is handled when the
requirements are met. One of onExitCodes and onPodConditions, but not
both, can be used in each rule.

## Constructor


    V1PodFailurePolicyRule$new(action = NULL, on_exit_codes = NULL,
      on_pod_conditions = NULL)
    x <- V1PodFailurePolicyRule$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `action`:

  String. Required.

- `on_exit_codes`:

  [V1PodFailurePolicyOnExitCodesRequirement](https://ian-flores.github.io/rk8s/reference/V1PodFailurePolicyOnExitCodesRequirement.md).

- `on_pod_conditions`:

  List of
  [V1PodFailurePolicyOnPodConditionsPattern](https://ian-flores.github.io/rk8s/reference/V1PodFailurePolicyOnPodConditionsPattern.md).
