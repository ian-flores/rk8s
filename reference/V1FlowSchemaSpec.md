# V1FlowSchemaSpec

FlowSchemaSpec describes how the FlowSchema's specification looks like.

## Details

Added in Kubernetes 1.29; clusters on older releases don't serve it.

## Constructor


    V1FlowSchemaSpec$new(distinguisher_method = NULL,
      matching_precedence = NULL, priority_level_configuration = NULL,
      rules = NULL)
    x <- V1FlowSchemaSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `distinguisher_method`:

  [V1FlowDistinguisherMethod](https://ian-flores.github.io/rk8s/reference/V1FlowDistinguisherMethod.md).

- `matching_precedence`:

  Integer.

- `priority_level_configuration`:

  [V1PriorityLevelConfigurationReference](https://ian-flores.github.io/rk8s/reference/V1PriorityLevelConfigurationReference.md).
  Required.

- `rules`:

  List of
  [V1PolicyRulesWithSubjects](https://ian-flores.github.io/rk8s/reference/V1PolicyRulesWithSubjects.md).
