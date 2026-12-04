# V1ResourceRule

ResourceRule is the list of actions the subject is allowed to perform on
resources. The list ordering isn't significant, may contain duplicates,
and possibly be incomplete.

## Constructor


    V1ResourceRule$new(api_groups = NULL, resource_names = NULL,
      resources = NULL, verbs = NULL)
    x <- V1ResourceRule$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_groups`:

  List of strings.

- `resource_names`:

  List of strings.

- `resources`:

  List of strings.

- `verbs`:

  List of strings. Required.
