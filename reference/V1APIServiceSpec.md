# V1APIServiceSpec

APIServiceSpec contains information for locating and communicating with
a server. Only https is supported, though you are able to disable
certificate verification.

## Constructor


    V1APIServiceSpec$new(ca_bundle = NULL, group = NULL,
      group_priority_minimum = NULL, insecure_skip_tls_verify = NULL,
      service = NULL, version = NULL, version_priority = NULL)
    x <- V1APIServiceSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `ca_bundle`:

  String.

- `group`:

  String.

- `group_priority_minimum`:

  Integer. Required.

- `insecure_skip_tls_verify`:

  Logical.

- `service`:

  [ApiregistrationV1ServiceReference](https://ian-flores.github.io/rk8s/reference/ApiregistrationV1ServiceReference.md).

- `version`:

  String.

- `version_priority`:

  Integer. Required.
