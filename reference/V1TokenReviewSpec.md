# V1TokenReviewSpec

TokenReviewSpec is a description of the token authentication request.

## Constructor


    V1TokenReviewSpec$new(audiences = NULL, token = NULL)
    x <- V1TokenReviewSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `audiences`:

  List of strings.

- `token`:

  String. Required.
