# V1FlockerVolumeSource

Represents a Flocker volume mounted by the Flocker agent. One and only
one of datasetName and datasetUUID should be set. Flocker volumes do not
support ownership management or SELinux relabeling.

## Constructor


    V1FlockerVolumeSource$new(dataset_name = NULL, dataset_uuid = NULL)
    x <- V1FlockerVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `dataset_name`:

  String.

- `dataset_uuid`:

  String.
