# V1ResourcePolicyRule

ResourcePolicyRule is a predicate that matches some resource requests,
testing the request's verb and the target resource. A ResourcePolicyRule
matches a resource request if and only if: (a) at least one member of
verbs matches the request, (b) at least one member of apiGroups matches
the request, (c) at least one member of resources matches the request,
and (d) either (d1) the request does not specify a namespace (i.e.,
\`Namespace==""\`) and clusterScope is true or (d2) the request
specifies a namespace and least one member of namespaces matches the
request's namespace.

## Details

Added in Kubernetes 1.29; clusters on older releases don't serve it.

## Constructor


    V1ResourcePolicyRule$new(api_groups = NULL, cluster_scope = NULL,
      namespaces = NULL, resources = NULL, verbs = NULL)
    x <- V1ResourcePolicyRule$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_groups`:

  List of strings. Required.

- `cluster_scope`:

  Logical.

- `namespaces`:

  List of strings.

- `resources`:

  List of strings. Required.

- `verbs`:

  List of strings. Required.
