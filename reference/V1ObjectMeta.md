# V1ObjectMeta

ObjectMeta is metadata that all persisted resources must have, which
includes all objects users must create.

## Constructor


    V1ObjectMeta$new(annotations = NULL, creation_timestamp = NULL,
      deletion_grace_period_seconds = NULL, deletion_timestamp = NULL,
      finalizers = NULL, generate_name = NULL, generation = NULL,
      labels = NULL, managed_fields = NULL, name = NULL, namespace = NULL,
      owner_references = NULL, resource_version = NULL, self_link = NULL,
      uid = NULL)
    x <- V1ObjectMeta$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `annotations`:

  Named list of strings.

- `creation_timestamp`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `deletion_grace_period_seconds`:

  Integer.

- `deletion_timestamp`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `finalizers`:

  List of strings.

- `generate_name`:

  String.

- `generation`:

  Integer.

- `labels`:

  Named list of strings.

- `managed_fields`:

  List of
  [V1ManagedFieldsEntry](https://ian-flores.github.io/rk8s/reference/V1ManagedFieldsEntry.md).

- `name`:

  String.

- `namespace`:

  String.

- `owner_references`:

  List of
  [V1OwnerReference](https://ian-flores.github.io/rk8s/reference/V1OwnerReference.md).

- `resource_version`:

  String.

- `self_link`:

  String.

- `uid`:

  String.
