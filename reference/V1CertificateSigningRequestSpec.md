# V1CertificateSigningRequestSpec

CertificateSigningRequestSpec contains the certificate request.

## Constructor


    V1CertificateSigningRequestSpec$new(expiration_seconds = NULL,
      extra = NULL, groups = NULL, request = NULL, signer_name = NULL,
      uid = NULL, usages = NULL, username = NULL)
    x <- V1CertificateSigningRequestSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `expiration_seconds`:

  Integer.

- `extra`:

  Named list of list of stringss.

- `groups`:

  List of strings.

- `request`:

  String. Required.

- `signer_name`:

  String. Required.

- `uid`:

  String.

- `usages`:

  List of strings.

- `username`:

  String.
