# V1LocalSubjectAccessReview

LocalSubjectAccessReview checks whether or not a user or group can
perform an action in a given namespace. Having a namespace scoped
resource makes it much easier to grant namespace scoped policy that
includes permissions checking.

## Constructor


    V1LocalSubjectAccessReview$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL, status = NULL)
    x <- V1LocalSubjectAccessReview$from_list(list(...))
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

  [V1SubjectAccessReviewSpec](https://ian-flores.github.io/rk8s/reference/V1SubjectAccessReviewSpec.md).
  Required.

- `status`:

  [V1SubjectAccessReviewStatus](https://ian-flores.github.io/rk8s/reference/V1SubjectAccessReviewStatus.md).
