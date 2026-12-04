# V1ResourceClaimTemplate

ResourceClaimTemplate is used to produce ResourceClaim objects.

## Details

Added in Kubernetes 1.34; clusters on older releases don't serve it.

## Constructor


    V1ResourceClaimTemplate$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL)
    x <- V1ResourceClaimTemplate$from_list(list(...))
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

  [V1ResourceClaimTemplateSpec](https://ian-flores.github.io/rk8s/reference/V1ResourceClaimTemplateSpec.md).
