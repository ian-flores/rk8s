# V1SubjectRulesReviewStatus

SubjectRulesReviewStatus contains the result of a rules check. This
check can be incomplete depending on the set of authorizers the server
is configured with and any errors experienced during evaluation. Because
authorization rules are additive, if a rule appears in a list it's safe
to assume the subject has that permission, even if that list is
incomplete.

## Constructor


    V1SubjectRulesReviewStatus$new(evaluation_error = NULL,
      incomplete = NULL, non_resource_rules = NULL, resource_rules = NULL)
    x <- V1SubjectRulesReviewStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `evaluation_error`:

  String.

- `incomplete`:

  Logical. Required.

- `non_resource_rules`:

  List of
  [V1NonResourceRule](https://ian-flores.github.io/rk8s/reference/V1NonResourceRule.md).
  Required.

- `resource_rules`:

  List of
  [V1ResourceRule](https://ian-flores.github.io/rk8s/reference/V1ResourceRule.md).
  Required.
