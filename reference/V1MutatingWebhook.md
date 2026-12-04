# V1MutatingWebhook

MutatingWebhook describes an admission webhook and the resources and
operations it applies to.

## Constructor


    V1MutatingWebhook$new(admission_review_versions = NULL,
      client_config = NULL, failure_policy = NULL, match_conditions = NULL,
      match_policy = NULL, name = NULL, namespace_selector = NULL,
      object_selector = NULL, reinvocation_policy = NULL, rules = NULL,
      side_effects = NULL, timeout_seconds = NULL)
    x <- V1MutatingWebhook$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `admission_review_versions`:

  List of strings. Required.

- `client_config`:

  [AdmissionregistrationV1WebhookClientConfig](https://ian-flores.github.io/rk8s/reference/AdmissionregistrationV1WebhookClientConfig.md).
  Required.

- `failure_policy`:

  String.

- `match_conditions`:

  List of
  [V1MatchCondition](https://ian-flores.github.io/rk8s/reference/V1MatchCondition.md).

- `match_policy`:

  String.

- `name`:

  String. Required.

- `namespace_selector`:

  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).

- `object_selector`:

  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).

- `reinvocation_policy`:

  String.

- `rules`:

  List of
  [V1RuleWithOperations](https://ian-flores.github.io/rk8s/reference/V1RuleWithOperations.md).

- `side_effects`:

  String. Required.

- `timeout_seconds`:

  Integer.
