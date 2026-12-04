# V1RuleWithOperations

RuleWithOperations is a tuple of Operations and Resources. It is
recommended to make sure that all the tuple expansions are valid.

## Constructor


    V1RuleWithOperations$new(api_groups = NULL, api_versions = NULL,
      operations = NULL, resources = NULL, scope = NULL)
    x <- V1RuleWithOperations$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_groups`:

  List of strings.

- `api_versions`:

  List of strings.

- `operations`:

  List of strings.

- `resources`:

  List of strings.

- `scope`:

  String.
