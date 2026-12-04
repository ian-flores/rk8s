# V1ClusterRoleBinding

ClusterRoleBinding references a ClusterRole, but not contain it. It can
reference a ClusterRole in the global namespace, and adds who
information via Subject.

## Constructor


    V1ClusterRoleBinding$new(api_version = NULL, kind = NULL,
      metadata = NULL, role_ref = NULL, subjects = NULL)
    x <- V1ClusterRoleBinding$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `role_ref`:

  [V1RoleRef](https://ian-flores.github.io/rk8s/reference/V1RoleRef.md).
  Required.

- `subjects`:

  List of
  [RbacV1Subject](https://ian-flores.github.io/rk8s/reference/RbacV1Subject.md).
