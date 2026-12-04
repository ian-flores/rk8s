# V1beta1ClusterTrustBundleSpec

ClusterTrustBundleSpec contains the signer and trust anchors.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta1ClusterTrustBundleSpec$new(signer_name = NULL,
      trust_bundle = NULL)
    x <- V1beta1ClusterTrustBundleSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `signer_name`:

  String.

- `trust_bundle`:

  String. Required.
