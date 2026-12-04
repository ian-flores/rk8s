# V1alpha3ShareableCapacityStatus

ShareableCapacityStatus reports aggregate amounts for a single shareable
capacity key.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3ShareableCapacityStatus$new(available = NULL, consumed = NULL,
      name = NULL, total = NULL)
    x <- V1alpha3ShareableCapacityStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `available`:

  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).
  Required.

- `consumed`:

  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).
  Required.

- `name`:

  String. Required.

- `total`:

  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).
  Required.
