# V1beta1CapacityRequirements

CapacityRequirements defines the capacity requirements for a specific
device request.

## Details

Added in Kubernetes 1.34; clusters on older releases don't serve it.

## Constructor


    V1beta1CapacityRequirements$new(requests = NULL)
    x <- V1beta1CapacityRequirements$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `requests`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).
