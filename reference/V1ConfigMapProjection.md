# V1ConfigMapProjection

Adapts a ConfigMap into a projected volume.

## Details

The contents of the target ConfigMap's Data field will be presented in a
projected volume as files using the keys in the Data field as the file
names, unless the items element is populated with specific mappings of
keys to paths. Note that this is identical to a configmap volume source
without the default mode.

## Constructor


    V1ConfigMapProjection$new(items = NULL, name = NULL, optional = NULL)
    x <- V1ConfigMapProjection$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `items`:

  List of
  [V1KeyToPath](https://ian-flores.github.io/rk8s/reference/V1KeyToPath.md).

- `name`:

  String.

- `optional`:

  Logical.
