# V1TokenReviewStatus

TokenReviewStatus is the result of the token authentication request.

## Constructor


    V1TokenReviewStatus$new(audiences = NULL, authenticated = NULL,
      error = NULL, user = NULL)
    x <- V1TokenReviewStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `audiences`:

  List of strings.

- `authenticated`:

  Logical.

- `error`:

  String.

- `user`:

  [V1UserInfo](https://ian-flores.github.io/rk8s/reference/V1UserInfo.md).
