# AuthenticationV1TokenRequest

TokenRequest requests a token for a given service account.

## Constructor


    AuthenticationV1TokenRequest$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL, status = NULL)
    x <- AuthenticationV1TokenRequest$from_list(list(...))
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

  [V1TokenRequestSpec](https://ian-flores.github.io/rk8s/reference/V1TokenRequestSpec.md).

- `status`:

  [V1TokenRequestStatus](https://ian-flores.github.io/rk8s/reference/V1TokenRequestStatus.md).
