# V1CertificateSigningRequest

CertificateSigningRequest objects provide a mechanism to obtain x509
certificates by submitting a certificate signing request, and having it
asynchronously approved and issued.

## Details

Kubelets use this API to obtain: 1. client certificates to authenticate
to kube-apiserver (with the
"kubernetes.io/kube-apiserver-client-kubelet" signerName). 2. serving
certificates for TLS endpoints kube-apiserver can connect to securely
(with the "kubernetes.io/kubelet-serving" signerName).

This API can be used to request client certificates to authenticate to
kube-apiserver (with the "kubernetes.io/kube-apiserver-client"
signerName), or to obtain certificates from custom non-Kubernetes
signers.

## Constructor


    V1CertificateSigningRequest$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL, status = NULL)
    x <- V1CertificateSigningRequest$from_list(list(...))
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

  [V1CertificateSigningRequestSpec](https://ian-flores.github.io/rk8s/reference/V1CertificateSigningRequestSpec.md).
  Required.

- `status`:

  [V1CertificateSigningRequestStatus](https://ian-flores.github.io/rk8s/reference/V1CertificateSigningRequestStatus.md).
