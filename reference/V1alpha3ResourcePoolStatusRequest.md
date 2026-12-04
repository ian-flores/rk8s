# V1alpha3ResourcePoolStatusRequest

ResourcePoolStatusRequest triggers a one-time calculation of resource
pool status based on the provided filters. Once status is set, the
request is considered complete and will not be reprocessed. Users should
delete and recreate requests to get updated information.

## Details

Added in Kubernetes 1.36; clusters on older releases don't serve it.

## Constructor


    V1alpha3ResourcePoolStatusRequest$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL, status = NULL)
    x <- V1alpha3ResourcePoolStatusRequest$from_list(list(...))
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
  Required.

- `spec`:

  [V1alpha3ResourcePoolStatusRequestSpec](https://ian-flores.github.io/rk8s/reference/V1alpha3ResourcePoolStatusRequestSpec.md).
  Required.

- `status`:

  [V1alpha3ResourcePoolStatusRequestStatus](https://ian-flores.github.io/rk8s/reference/V1alpha3ResourcePoolStatusRequestStatus.md).
