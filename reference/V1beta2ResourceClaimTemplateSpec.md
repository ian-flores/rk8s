# V1beta2ResourceClaimTemplateSpec

ResourceClaimTemplateSpec contains the metadata and fields for a
ResourceClaim.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta2ResourceClaimTemplateSpec$new(metadata = NULL, spec = NULL)
    x <- V1beta2ResourceClaimTemplateSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `spec`:

  [V1beta2ResourceClaimSpec](https://ian-flores.github.io/rk8s/reference/V1beta2ResourceClaimSpec.md).
