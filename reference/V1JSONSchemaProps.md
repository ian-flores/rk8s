# V1JSONSchemaProps

JSONSchemaProps is a JSON-Schema following Specification Draft 4
(http://json-schema.org/).

## Constructor


    V1JSONSchemaProps$new(_ref = NULL, _schema = NULL,
      additional_items = NULL, additional_properties = NULL, all_of = NULL,
      any_of = NULL, default = NULL, definitions = NULL,
      dependencies = NULL, description = NULL, enum = NULL, example = NULL,
      exclusive_maximum = NULL, exclusive_minimum = NULL,
      external_docs = NULL, format = NULL, id = NULL, items = NULL,
      max_items = NULL, max_length = NULL, max_properties = NULL,
      maximum = NULL, min_items = NULL, min_length = NULL,
      min_properties = NULL, minimum = NULL, multiple_of = NULL, not = NULL,
      nullable = NULL, one_of = NULL, pattern = NULL,
      pattern_properties = NULL, properties = NULL, required = NULL,
      title = NULL, type = NULL, unique_items = NULL,
      x_kubernetes_embedded_resource = NULL,
      x_kubernetes_int_or_string = NULL, x_kubernetes_list_map_keys = NULL,
      x_kubernetes_list_type = NULL, x_kubernetes_map_type = NULL,
      x_kubernetes_preserve_unknown_fields = NULL,
      x_kubernetes_validations = NULL)
    x <- V1JSONSchemaProps$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `_ref`:

  String.

- `_schema`:

  String.

- `additional_items`:

  [V1JSONSchemaPropsOrBool](https://ian-flores.github.io/rk8s/reference/V1JSONSchemaPropsOrBool.md).

- `additional_properties`:

  [V1JSONSchemaPropsOrBool](https://ian-flores.github.io/rk8s/reference/V1JSONSchemaPropsOrBool.md).

- `all_of`:

  List of V1JSONSchemaProps.

- `any_of`:

  List of V1JSONSchemaProps.

- `default`:

  [V1JSON](https://ian-flores.github.io/rk8s/reference/V1JSON.md).

- `definitions`:

  Named list of V1JSONSchemaProps.

- `dependencies`:

  Named list of
  [V1JSONSchemaPropsOrStringArray](https://ian-flores.github.io/rk8s/reference/V1JSONSchemaPropsOrStringArray.md).

- `description`:

  String.

- `enum`:

  List of
  [V1JSON](https://ian-flores.github.io/rk8s/reference/V1JSON.md).

- `example`:

  [V1JSON](https://ian-flores.github.io/rk8s/reference/V1JSON.md).

- `exclusive_maximum`:

  Logical.

- `exclusive_minimum`:

  Logical.

- `external_docs`:

  [V1ExternalDocumentation](https://ian-flores.github.io/rk8s/reference/V1ExternalDocumentation.md).

- `format`:

  String.

- `id`:

  String.

- `items`:

  [V1JSONSchemaPropsOrArray](https://ian-flores.github.io/rk8s/reference/V1JSONSchemaPropsOrArray.md).

- `max_items`:

  Integer.

- `max_length`:

  Integer.

- `max_properties`:

  Integer.

- `maximum`:

  Number.

- `min_items`:

  Integer.

- `min_length`:

  Integer.

- `min_properties`:

  Integer.

- `minimum`:

  Number.

- `multiple_of`:

  Number.

- `not`:

  V1JSONSchemaProps.

- `nullable`:

  Logical.

- `one_of`:

  List of V1JSONSchemaProps.

- `pattern`:

  String.

- `pattern_properties`:

  Named list of V1JSONSchemaProps.

- `properties`:

  Named list of V1JSONSchemaProps.

- `required`:

  List of strings.

- `title`:

  String.

- `type`:

  String.

- `unique_items`:

  Logical.

- `x_kubernetes_embedded_resource`:

  Logical.

- `x_kubernetes_int_or_string`:

  Logical.

- `x_kubernetes_list_map_keys`:

  List of strings.

- `x_kubernetes_list_type`:

  String.

- `x_kubernetes_map_type`:

  String.

- `x_kubernetes_preserve_unknown_fields`:

  Logical.

- `x_kubernetes_validations`:

  List of
  [V1ValidationRule](https://ian-flores.github.io/rk8s/reference/V1ValidationRule.md).
