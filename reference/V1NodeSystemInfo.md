# V1NodeSystemInfo

NodeSystemInfo is a set of ids/uuids to uniquely identify the node.

## Constructor


    V1NodeSystemInfo$new(architecture = NULL, boot_id = NULL,
      container_runtime_version = NULL, kernel_version = NULL,
      kube_proxy_version = NULL, kubelet_version = NULL, machine_id = NULL,
      operating_system = NULL, os_image = NULL,
      running_in_user_namespace = NULL, swap = NULL, system_uuid = NULL)
    x <- V1NodeSystemInfo$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `architecture`:

  String. Required.

- `boot_id`:

  String. Required.

- `container_runtime_version`:

  String. Required.

- `kernel_version`:

  String. Required.

- `kube_proxy_version`:

  String. Required.

- `kubelet_version`:

  String. Required.

- `machine_id`:

  String. Required.

- `operating_system`:

  String. Required.

- `os_image`:

  String. Required.

- `running_in_user_namespace`:

  Logical.

- `swap`:

  [V1NodeSwapStatus](https://ian-flores.github.io/rk8s/reference/V1NodeSwapStatus.md).

- `system_uuid`:

  String. Required.
