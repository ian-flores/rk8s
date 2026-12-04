# V1ManagedFieldsEntry

ManagedFieldsEntry is a workflow-id, a FieldSet and the group version of
the resource that the fieldset applies to.

## Constructor


    V1ManagedFieldsEntry$new(api_version = NULL, fields_type = NULL,
      fields_v1 = NULL, manager = NULL, operation = NULL,
      subresource = NULL, time = NULL)
    x <- V1ManagedFieldsEntry$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `fields_type`:

  String.

- `fields_v1`:

  [V1FieldsV1](https://ian-flores.github.io/rk8s/reference/V1FieldsV1.md).

- `manager`:

  String.

- `operation`:

  String.

- `subresource`:

  String.

- `time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).
