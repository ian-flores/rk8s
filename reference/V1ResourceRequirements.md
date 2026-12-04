# V1ResourceRequirements

ResourceRequirements describes the compute resource requirements.

## Constructor


    V1ResourceRequirements$new(claims = NULL, limits = NULL,
      requests = NULL)
    x <- V1ResourceRequirements$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `claims`:

  List of
  [V1ResourceClaim](https://ian-flores.github.io/rk8s/reference/V1ResourceClaim.md).

- `limits`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `requests`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).
