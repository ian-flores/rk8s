# V1PolicyRulesWithSubjects

PolicyRulesWithSubjects prescribes a test that applies to a request to
an apiserver. The test considers the subject making the request, the
verb being requested, and the resource to be acted upon. This
PolicyRulesWithSubjects matches a request if and only if both (a) at
least one member of subjects matches the request and (b) at least one
member of resourceRules or nonResourceRules matches the request.

## Details

Added in Kubernetes 1.29; clusters on older releases don't serve it.

## Constructor


    V1PolicyRulesWithSubjects$new(non_resource_rules = NULL,
      resource_rules = NULL, subjects = NULL)
    x <- V1PolicyRulesWithSubjects$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `non_resource_rules`:

  List of
  [V1NonResourcePolicyRule](https://ian-flores.github.io/rk8s/reference/V1NonResourcePolicyRule.md).

- `resource_rules`:

  List of
  [V1ResourcePolicyRule](https://ian-flores.github.io/rk8s/reference/V1ResourcePolicyRule.md).

- `subjects`:

  List of
  [FlowcontrolV1Subject](https://ian-flores.github.io/rk8s/reference/FlowcontrolV1Subject.md).
  Required.
