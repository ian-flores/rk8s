# V1beta1NetworkDeviceData

NetworkDeviceData provides network-related details for the allocated
device. This information may be filled by drivers or other components to
configure or identify the device within a network context.

## Details

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1beta1NetworkDeviceData$new(hardware_address = NULL,
      interface_name = NULL, ips = NULL)
    x <- V1beta1NetworkDeviceData$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `hardware_address`:

  String.

- `interface_name`:

  String.

- `ips`:

  List of strings.
