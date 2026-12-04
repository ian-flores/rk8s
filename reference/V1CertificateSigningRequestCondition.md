# V1CertificateSigningRequestCondition

CertificateSigningRequestCondition describes a condition of a
CertificateSigningRequest object

## Constructor


    V1CertificateSigningRequestCondition$new(last_transition_time = NULL,
      last_update_time = NULL, message = NULL, reason = NULL, status = NULL,
      type = NULL)
    x <- V1CertificateSigningRequestCondition$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `last_transition_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `last_update_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `message`:

  String.

- `reason`:

  String.

- `status`:

  String. Required.

- `type`:

  String. Required.
