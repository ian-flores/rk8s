# V1beta1PodCertificateRequestStatus

PodCertificateRequestStatus describes the status of the request, and
holds the certificate data if the request is issued.

## Details

Added in Kubernetes 1.35; clusters on older releases don't serve it.

## Constructor


    V1beta1PodCertificateRequestStatus$new(begin_refresh_at = NULL,
      certificate_chain = NULL, conditions = NULL, not_after = NULL,
      not_before = NULL)
    x <- V1beta1PodCertificateRequestStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `begin_refresh_at`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `certificate_chain`:

  String.

- `conditions`:

  List of
  [V1Condition](https://ian-flores.github.io/rk8s/reference/V1Condition.md).

- `not_after`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `not_before`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).
