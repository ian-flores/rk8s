# V1alpha1MatchResources

MatchResources decides whether to run the admission control policy on an
object based on whether it meets the match criteria. The exclude rules
take precedence over include rules (if a resource matches both, it is
excluded)

## Constructor


    V1alpha1MatchResources$new(exclude_resource_rules = NULL,
      match_policy = NULL, namespace_selector = NULL,
      object_selector = NULL, resource_rules = NULL)
    x <- V1alpha1MatchResources$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `exclude_resource_rules`:

  List of
  [V1alpha1NamedRuleWithOperations](https://ian-flores.github.io/rk8s/reference/V1alpha1NamedRuleWithOperations.md).

- `match_policy`:

  String.

- `namespace_selector`:

  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).

- `object_selector`:

  [V1LabelSelector](https://ian-flores.github.io/rk8s/reference/V1LabelSelector.md).

- `resource_rules`:

  List of
  [V1alpha1NamedRuleWithOperations](https://ian-flores.github.io/rk8s/reference/V1alpha1NamedRuleWithOperations.md).
