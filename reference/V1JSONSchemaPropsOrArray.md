# V1JSONSchemaPropsOrArray

JSONSchemaPropsOrArray represents a value that can either be a
JSONSchemaProps or an array of JSONSchemaProps. Mainly here for
serialization purposes.

## Constructor


    V1JSONSchemaPropsOrArray$new(value = NULL)
    x <- V1JSONSchemaPropsOrArray$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `value`:

  The value as sent on the wire (a string, number or list).
