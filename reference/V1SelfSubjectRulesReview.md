# V1SelfSubjectRulesReview

SelfSubjectRulesReview enumerates the set of actions the current user
can perform within a namespace. The returned list of actions may be
incomplete depending on the server's authorization mode, and any errors
experienced during the evaluation. SelfSubjectRulesReview should be used
by UIs to show/hide actions, or to quickly let an end user reason about
their permissions. It should NOT Be used by external systems to drive
authorization decisions as this raises confused deputy, cache
lifetime/revocation, and correctness concerns. SubjectAccessReview, and
LocalAccessReview are the correct way to defer authorization decisions
to the API server.

## Constructor


    V1SelfSubjectRulesReview$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL, status = NULL)
    x <- V1SelfSubjectRulesReview$from_list(list(...))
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

  [V1SelfSubjectRulesReviewSpec](https://ian-flores.github.io/rk8s/reference/V1SelfSubjectRulesReviewSpec.md).
  Required.

- `status`:

  [V1SubjectRulesReviewStatus](https://ian-flores.github.io/rk8s/reference/V1SubjectRulesReviewStatus.md).
