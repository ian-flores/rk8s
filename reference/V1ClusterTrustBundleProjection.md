# V1ClusterTrustBundleProjection

ClusterTrustBundleProjection describes how to select a set of
ClusterTrustBundle objects and project their contents into the pod
filesystem.

## Details

Added in Kubernetes 1.29; clusters on older releases don't serve it.

## Constructor


    V1ClusterTrustBundleProjection$new(label_selector = NULL, name = NULL,
      optional = NULL, path = NULL, signer_name = NULL, user = NULL)
    x <- V1ClusterTrustBundleProjection$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `label_selector`:

  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).

- `name`:

  String.

- `optional`:

  Logical.

- `path`:

  String. Required.

- `signer_name`:

  String.

- `user`:

  Integer.
