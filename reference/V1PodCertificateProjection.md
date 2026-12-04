# V1PodCertificateProjection

PodCertificateProjection provides a private key and X.509 certificate in
the pod filesystem.

## Details

Added in Kubernetes 1.34; clusters on older releases don't serve it.

## Constructor


    V1PodCertificateProjection$new(certificate_chain_path = NULL,
      credential_bundle_path = NULL, key_path = NULL, key_type = NULL,
      max_expiration_seconds = NULL, signer_name = NULL, user = NULL,
      user_annotations = NULL)
    x <- V1PodCertificateProjection$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `certificate_chain_path`:

  String.

- `credential_bundle_path`:

  String.

- `key_path`:

  String.

- `key_type`:

  String. Required.

- `max_expiration_seconds`:

  Integer.

- `signer_name`:

  String. Required.

- `user`:

  Integer.

- `user_annotations`:

  Named list of strings.
