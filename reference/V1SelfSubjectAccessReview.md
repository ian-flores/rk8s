# V1SelfSubjectAccessReview

SelfSubjectAccessReview checks whether or the current user can perform
an action. Not filling in a spec.namespace means "in all namespaces".
Self is a special case, because users should always be able to check
whether they can perform an action

## Constructor


    V1SelfSubjectAccessReview$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL, status = NULL)
    x <- V1SelfSubjectAccessReview$from_list(list(...))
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

  [V1SelfSubjectAccessReviewSpec](https://ian-flores.github.io/rk8s/reference/V1SelfSubjectAccessReviewSpec.md).
  Required.

- `status`:

  [V1SubjectAccessReviewStatus](https://ian-flores.github.io/rk8s/reference/V1SubjectAccessReviewStatus.md).
