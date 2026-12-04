# V1PodCertificateRequestList

PodCertificateRequestList is a collection of PodCertificateRequest
objects

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1PodCertificateRequestList$new(api_version = NULL, items = NULL,
      kind = NULL, metadata = NULL)
    x <- V1PodCertificateRequestList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1PodCertificateRequest](https://ian-flores.github.io/rk8s/reference/V1PodCertificateRequest.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
