# V1AzureFilePersistentVolumeSource

AzureFile represents an Azure File Service mount on the host and bind
mount to the pod.

## Constructor


    V1AzureFilePersistentVolumeSource$new(read_only = NULL,
      secret_name = NULL, secret_namespace = NULL, share_name = NULL)
    x <- V1AzureFilePersistentVolumeSource$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `read_only`:

  Logical.

- `secret_name`:

  String. Required.

- `secret_namespace`:

  String.

- `share_name`:

  String. Required.
