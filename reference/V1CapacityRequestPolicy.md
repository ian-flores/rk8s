# V1CapacityRequestPolicy

CapacityRequestPolicy defines how requests consume device capacity.

## Details

Must not set more than one ValidRequestValues.

Added in Kubernetes 1.34; clusters on older releases don't serve it.

## Constructor


    V1CapacityRequestPolicy$new(default = NULL, valid_range = NULL,
      valid_values = NULL)
    x <- V1CapacityRequestPolicy$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `default`:

  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `valid_range`:

  [V1CapacityRequestPolicyRange](https://ian-flores.github.io/rk8s/reference/V1CapacityRequestPolicyRange.md).

- `valid_values`:

  List of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).
