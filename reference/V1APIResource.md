# V1APIResource

APIResource specifies the name of a resource and whether it is
namespaced.

## Constructor


    V1APIResource$new(categories = NULL, group = NULL, kind = NULL,
      name = NULL, namespaced = NULL, short_names = NULL,
      singular_name = NULL, storage_version_hash = NULL, verbs = NULL,
      version = NULL)
    x <- V1APIResource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `categories`:

  List of strings.

- `group`:

  String.

- `kind`:

  String. Required.

- `name`:

  String. Required.

- `namespaced`:

  Logical. Required.

- `short_names`:

  List of strings.

- `singular_name`:

  String. Required.

- `storage_version_hash`:

  String.

- `verbs`:

  List of strings. Required.

- `version`:

  String.
