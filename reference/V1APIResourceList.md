# V1APIResourceList

APIResourceList is a list of APIResource, it is used to expose the name
of the resources supported in a specific group and version, and if the
resource is namespaced.

## Constructor


    V1APIResourceList$new(api_version = NULL, group_version = NULL,
      kind = NULL, resources = NULL)
    x <- V1APIResourceList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `group_version`:

  String. Required.

- `kind`:

  String.

- `resources`:

  List of
  [V1APIResource](https://ian-flores.github.io/rk8s/reference/V1APIResource.md).
  Required.
