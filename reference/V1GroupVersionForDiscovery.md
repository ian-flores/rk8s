# V1GroupVersionForDiscovery

GroupVersion contains the "group/version" and "version" string of a
version. It is made a struct to keep extensibility.

## Constructor


    V1GroupVersionForDiscovery$new(group_version = NULL, version = NULL)
    x <- V1GroupVersionForDiscovery$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `group_version`:

  String. Required.

- `version`:

  String. Required.
