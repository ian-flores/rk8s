# V1ResourceAttributes

ResourceAttributes includes the authorization attributes available for
resource requests to the Authorizer interface

## Constructor


    V1ResourceAttributes$new(field_selector = NULL, group = NULL,
      label_selector = NULL, name = NULL, namespace = NULL, resource = NULL,
      subresource = NULL, verb = NULL, version = NULL)
    x <- V1ResourceAttributes$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `field_selector`:

  [V1FieldSelectorAttributes](https://ian-flores.github.io/rk8s/reference/V1FieldSelectorAttributes.md).

- `group`:

  String.

- `label_selector`:

  [V1LabelSelectorAttributes](https://ian-flores.github.io/rk8s/reference/V1LabelSelectorAttributes.md).

- `name`:

  String.

- `namespace`:

  String.

- `resource`:

  String.

- `subresource`:

  String.

- `verb`:

  String.

- `version`:

  String.
