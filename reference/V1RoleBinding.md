# V1RoleBinding

RoleBinding references a role, but does not contain it. It can reference
a Role in the same namespace or a ClusterRole in the global namespace.
It adds who information via Subjects and namespace information by which
namespace it exists in. RoleBindings in a given namespace only have
effect in that namespace.

## Constructor


    V1RoleBinding$new(api_version = NULL, kind = NULL, metadata = NULL,
      role_ref = NULL, subjects = NULL)
    x <- V1RoleBinding$from_list(list(...))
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
