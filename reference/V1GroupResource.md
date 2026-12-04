# V1GroupResource

GroupResource specifies a Group and a Resource, but does not force a
version. This is useful for identifying concepts during lookup stages
without having partially valid types

## Details

Added in Kubernetes 1.35; clusters on older releases don't serve it.

## Constructor


    V1GroupResource$new(group = NULL, resource = NULL)
    x <- V1GroupResource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `group`:

  String. Required.

- `resource`:

  String. Required.
