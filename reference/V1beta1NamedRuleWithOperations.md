# V1beta1NamedRuleWithOperations

NamedRuleWithOperations is a tuple of Operations and Resources with
ResourceNames.

## Details

Added in Kubernetes 1.28; clusters on older releases don't serve it.

## Constructor


    V1beta1NamedRuleWithOperations$new(api_groups = NULL,
      api_versions = NULL, operations = NULL, resource_names = NULL,
      resources = NULL, scope = NULL)
    x <- V1beta1NamedRuleWithOperations$from_list(list(...))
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

- `resource_names`:

  List of strings.

- `resources`:

  List of strings.

- `scope`:

  String.
