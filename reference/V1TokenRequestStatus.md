# V1TokenRequestStatus

TokenRequestStatus is the result of a token request.

## Constructor


    V1TokenRequestStatus$new(expiration_timestamp = NULL, token = NULL)
    x <- V1TokenRequestStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `expiration_timestamp`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `token`:

  String.
