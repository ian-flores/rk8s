# V2HPAScalingRules

HPAScalingRules configures the scaling behavior for one direction via
scaling Policy Rules and a configurable metric tolerance.

## Details

Scaling Policy Rules are applied after calculating DesiredReplicas from
metrics for the HPA. They can limit the scaling velocity by specifying
scaling policies. They can prevent flapping by specifying the
stabilization window, so that the number of replicas is not set
instantly, instead, the safest value from the stabilization window is
chosen.

The tolerance is applied to the metric values and prevents scaling too
eagerly for small metric variations.

## Constructor


    V2HPAScalingRules$new(policies = NULL, select_policy = NULL,
      stabilization_window_seconds = NULL, tolerance = NULL)
    x <- V2HPAScalingRules$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `policies`:

  List of
  [V2HPAScalingPolicy](https://ian-flores.github.io/rk8s/reference/V2HPAScalingPolicy.md).

- `select_policy`:

  String.

- `stabilization_window_seconds`:

  Integer.

- `tolerance`:

  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).
