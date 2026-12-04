# V1beta1PodCertificateRequest

PodCertificateRequest encodes a pod requesting a certificate from a
given signer.

## Details

Kubelets use this API to implement podCertificate projected volumes

Added in Kubernetes 1.35; clusters on older releases don't serve it.

## Constructor


    V1beta1PodCertificateRequest$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL, status = NULL)
    x <- V1beta1PodCertificateRequest$from_list(list(...))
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

  [V1beta1PodCertificateRequestSpec](https://ian-flores.github.io/rk8s/reference/V1beta1PodCertificateRequestSpec.md).
  Required.

- `status`:

  [V1beta1PodCertificateRequestStatus](https://ian-flores.github.io/rk8s/reference/V1beta1PodCertificateRequestStatus.md).
