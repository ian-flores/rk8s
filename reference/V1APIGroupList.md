# V1APIGroupList

APIGroupList is a list of APIGroup, to allow clients to discover the API
at /apis.

## Constructor


    V1APIGroupList$new(api_version = NULL, groups = NULL, kind = NULL)
    x <- V1APIGroupList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `groups`:

  List of
  [V1APIGroup](https://ian-flores.github.io/rk8s/reference/V1APIGroup.md).
  Required.

- `kind`:

  String.
