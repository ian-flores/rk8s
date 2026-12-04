# V1NonResourcePolicyRule

NonResourcePolicyRule is a predicate that matches non-resource requests
according to their verb and the target non-resource URL. A
NonResourcePolicyRule matches a request if and only if both (a) at least
one member of verbs matches the request and (b) at least one member of
nonResourceURLs matches the request.

## Details

Added in Kubernetes 1.29; clusters on older releases don't serve it.

## Constructor


    V1NonResourcePolicyRule$new(non_resource_ur_ls = NULL, verbs = NULL)
    x <- V1NonResourcePolicyRule$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `non_resource_ur_ls`:

  List of strings. Required.

- `verbs`:

  List of strings. Required.
