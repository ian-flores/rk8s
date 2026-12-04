# V1SecretProjection

Adapts a secret into a projected volume.

## Details

The contents of the target Secret's Data field will be presented in a
projected volume as files using the keys in the Data field as the file
names. Note that this is identical to a secret volume source without the
default mode.

## Constructor


    V1SecretProjection$new(items = NULL, name = NULL, optional = NULL)
    x <- V1SecretProjection$from_list(list(...))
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
