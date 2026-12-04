# V1beta2DeviceClassList

DeviceClassList is a collection of classes.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta2DeviceClassList$new(api_version = NULL, items = NULL,
      kind = NULL, metadata = NULL)
    x <- V1beta2DeviceClassList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1beta2DeviceClass](https://ian-flores.github.io/rk8s/reference/V1beta2DeviceClass.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
