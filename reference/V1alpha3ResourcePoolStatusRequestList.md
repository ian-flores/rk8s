# V1alpha3ResourcePoolStatusRequestList

ResourcePoolStatusRequestList is a collection of
ResourcePoolStatusRequests.

## Details

Added in Kubernetes 1.36; clusters on older releases don't serve it.

## Constructor


    V1alpha3ResourcePoolStatusRequestList$new(api_version = NULL,
      items = NULL, kind = NULL, metadata = NULL)
    x <- V1alpha3ResourcePoolStatusRequestList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1alpha3ResourcePoolStatusRequest](https://ian-flores.github.io/rk8s/reference/V1alpha3ResourcePoolStatusRequest.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
