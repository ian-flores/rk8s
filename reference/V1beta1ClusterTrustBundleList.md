# V1beta1ClusterTrustBundleList

ClusterTrustBundleList is a collection of ClusterTrustBundle objects

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta1ClusterTrustBundleList$new(api_version = NULL, items = NULL,
      kind = NULL, metadata = NULL)
    x <- V1beta1ClusterTrustBundleList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1beta1ClusterTrustBundle](https://ian-flores.github.io/rk8s/reference/V1beta1ClusterTrustBundle.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
