# V1ResourceQuotaStatus

ResourceQuotaStatus defines the enforced hard limits and observed use.

## Constructor


    V1ResourceQuotaStatus$new(hard = NULL, used = NULL)
    x <- V1ResourceQuotaStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `hard`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `used`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).
