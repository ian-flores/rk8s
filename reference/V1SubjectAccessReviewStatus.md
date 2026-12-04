# V1SubjectAccessReviewStatus

SubjectAccessReviewStatus

## Constructor


    V1SubjectAccessReviewStatus$new(allowed = NULL, denied = NULL,
      evaluation_error = NULL, reason = NULL)
    x <- V1SubjectAccessReviewStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `allowed`:

  Logical. Required.

- `denied`:

  Logical.

- `evaluation_error`:

  String.

- `reason`:

  String.
