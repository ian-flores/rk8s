# V1SelfSubjectReview

SelfSubjectReview contains the user information that the kube-apiserver
has about the user making this request. When using impersonation, users
will receive the user info of the user being impersonated. If
impersonation or request header authentication is used, any extra keys
will have their case ignored and returned as lowercase.

## Details

Added in Kubernetes 1.28; clusters on older releases don't serve it.

## Constructor


    V1SelfSubjectReview$new(api_version = NULL, kind = NULL,
      metadata = NULL, status = NULL)
    x <- V1SelfSubjectReview$from_list(list(...))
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

- `status`:

  [V1SelfSubjectReviewStatus](https://ian-flores.github.io/rk8s/reference/V1SelfSubjectReviewStatus.md).
