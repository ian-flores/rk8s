# V1CertificateSigningRequestStatus

CertificateSigningRequestStatus contains conditions used to indicate
approved/denied/failed status of the request, and the issued
certificate.

## Constructor


    V1CertificateSigningRequestStatus$new(certificate = NULL,
      conditions = NULL)
    x <- V1CertificateSigningRequestStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `certificate`:

  String.

- `conditions`:

  List of
  [V1CertificateSigningRequestCondition](https://ian-flores.github.io/rk8s/reference/V1CertificateSigningRequestCondition.md).
