# V1alpha3CompositePodGroupList

CompositePodGroupList contains a list of CompositePodGroup resources.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3CompositePodGroupList$new(api_version = NULL, items = NULL,
      kind = NULL, metadata = NULL)
    x <- V1alpha3CompositePodGroupList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [V1alpha3CompositePodGroup](https://ian-flores.github.io/rk8s/reference/V1alpha3CompositePodGroup.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
