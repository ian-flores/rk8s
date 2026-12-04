# V1VolumeAttributesClassList

VolumeAttributesClassList is a collection of VolumeAttributesClass
objects.

## Details

Added in Kubernetes 1.34; clusters on older releases don't serve it.

## Constructor


    V1VolumeAttributesClassList$new(api_version = NULL, items = NULL,
      kind = NULL, metadata = NULL)
    x <- V1VolumeAttributesClassList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1VolumeAttributesClass](https://ian-flores.github.io/rk8s/reference/V1VolumeAttributesClass.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
