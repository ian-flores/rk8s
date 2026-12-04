# V1CustomResourceDefinitionStatus

CustomResourceDefinitionStatus indicates the state of the
CustomResourceDefinition

## Constructor


    V1CustomResourceDefinitionStatus$new(accepted_names = NULL,
      conditions = NULL, observed_generation = NULL, stored_versions = NULL)
    x <- V1CustomResourceDefinitionStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `accepted_names`:

  [V1CustomResourceDefinitionNames](https://ian-flores.github.io/rk8s/reference/V1CustomResourceDefinitionNames.md).

- `conditions`:

  List of
  [V1CustomResourceDefinitionCondition](https://ian-flores.github.io/rk8s/reference/V1CustomResourceDefinitionCondition.md).

- `observed_generation`:

  Integer.

- `stored_versions`:

  List of strings.
