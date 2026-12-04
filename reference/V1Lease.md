# V1Lease

Lease defines a lease concept.

## Constructor


    V1Lease$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL)
    x <- V1Lease$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `spec`:

  [V1LeaseSpec](https://ian-flores.github.io/rk8s/reference/V1LeaseSpec.md).
