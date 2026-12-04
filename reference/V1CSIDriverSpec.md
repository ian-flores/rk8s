# V1CSIDriverSpec

CSIDriverSpec is the specification of a CSIDriver.

## Constructor


    V1CSIDriverSpec$new(attach_required = NULL, fs_group_policy = NULL,
      node_allocatable_update_period_seconds = NULL,
      pod_info_on_mount = NULL, prevent_pod_scheduling_if_missing = NULL,
      requires_republish = NULL, se_linux_mount = NULL,
      service_account_token_in_secrets = NULL, storage_capacity = NULL,
      token_requests = NULL, volume_lifecycle_modes = NULL)
    x <- V1CSIDriverSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `attach_required`:

  Logical.

- `fs_group_policy`:

  String.

- `node_allocatable_update_period_seconds`:

  Integer.

- `pod_info_on_mount`:

  Logical.

- `prevent_pod_scheduling_if_missing`:

  Logical.

- `requires_republish`:

  Logical.

- `se_linux_mount`:

  Logical.

- `service_account_token_in_secrets`:

  Logical.

- `storage_capacity`:

  Logical.

- `token_requests`:

  List of
  [StorageV1TokenRequest](https://ian-flores.github.io/rk8s/reference/StorageV1TokenRequest.md).

- `volume_lifecycle_modes`:

  List of strings.
