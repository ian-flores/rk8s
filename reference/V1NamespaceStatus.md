# V1NamespaceStatus

NamespaceStatus is information about the current status of a Namespace.

## Constructor


    V1NamespaceStatus$new(conditions = NULL, phase = NULL)
    x <- V1NamespaceStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `conditions`:

  List of
  [V1NamespaceCondition](https://ian-flores.github.io/rk8s/reference/V1NamespaceCondition.md).

- `phase`:

  String.
