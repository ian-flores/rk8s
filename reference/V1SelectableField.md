# V1SelectableField

SelectableField specifies the JSON path of a field that may be used with
field selectors.

## Details

Added in Kubernetes 1.30; clusters on older releases don't serve it.

## Constructor


    V1SelectableField$new(json_path = NULL)
    x <- V1SelectableField$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `json_path`:

  String. Required.
