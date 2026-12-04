# V1beta1ClusterTrustBundle

ClusterTrustBundle is a cluster-scoped container for X.509 trust anchors
(root certificates).

## Details

ClusterTrustBundle objects are considered to be readable by any
authenticated user in the cluster, because they can be mounted by pods
using the \`clusterTrustBundle\` projection. All service accounts have
read access to ClusterTrustBundles by default. Users who only have
namespace-level access to a cluster can read ClusterTrustBundles by
impersonating a serviceaccount that they have access to.

It can be optionally associated with a particular signer, in which case
it contains one valid set of trust anchors for that signer. Signers may
have multiple associated ClusterTrustBundles; each is an independent set
of trust anchors for that signer. Admission control is used to enforce
that only users with permissions on the signer can create or modify the
corresponding bundle.

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta1ClusterTrustBundle$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL)
    x <- V1beta1ClusterTrustBundle$from_list(list(...))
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

  [V1beta1ClusterTrustBundleSpec](https://ian-flores.github.io/rk8s/reference/V1beta1ClusterTrustBundleSpec.md).
  Required.
