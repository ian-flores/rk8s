# V1PolicyRule

PolicyRule holds information that describes a policy rule, but does not
contain information about who the rule applies to or which namespace the
rule applies to.

## Constructor


    V1PolicyRule$new(api_groups = NULL, non_resource_ur_ls = NULL,
      resource_names = NULL, resources = NULL, verbs = NULL)
    x <- V1PolicyRule$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_groups`:

  List of strings.

- `non_resource_ur_ls`:

  List of strings.

- `resource_names`:

  List of strings.

- `resources`:

  List of strings.

- `verbs`:

  List of strings. Required.
