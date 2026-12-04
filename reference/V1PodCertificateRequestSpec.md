# V1PodCertificateRequestSpec

PodCertificateRequestSpec describes the certificate request. All fields
are immutable after creation.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1PodCertificateRequestSpec$new(max_expiration_seconds = NULL,
      node_name = NULL, node_uid = NULL, pod_name = NULL, pod_uid = NULL,
      service_account_name = NULL, service_account_uid = NULL,
      signer_name = NULL, stub_pkcs10_request = NULL,
      unverified_user_annotations = NULL)
    x <- V1PodCertificateRequestSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `max_expiration_seconds`:

  Integer.

- `node_name`:

  String. Required.

- `node_uid`:

  String. Required.

- `pod_name`:

  String. Required.

- `pod_uid`:

  String. Required.

- `service_account_name`:

  String. Required.

- `service_account_uid`:

  String. Required.

- `signer_name`:

  String. Required.

- `stub_pkcs10_request`:

  String. Required.

- `unverified_user_annotations`:

  Named list of strings.
