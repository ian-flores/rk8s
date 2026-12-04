# V1TokenReview

TokenReview attempts to authenticate a token to a known user. Note:
TokenReview requests may be cached by the webhook token authenticator
plugin in the kube-apiserver.

## Constructor


    V1TokenReview$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL, status = NULL)
    x <- V1TokenReview$from_list(list(...))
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

  [V1TokenReviewSpec](https://ian-flores.github.io/rk8s/reference/V1TokenReviewSpec.md).
  Required.

- `status`:

  [V1TokenReviewStatus](https://ian-flores.github.io/rk8s/reference/V1TokenReviewStatus.md).
