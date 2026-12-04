# V1beta2DeviceRequest

DeviceRequest is a request for devices required for a claim. This is
typically a request for a single resource like a device, but can also
ask for several identical devices. With FirstAvailable it is also
possible to provide a prioritized list of requests.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta2DeviceRequest$new(exactly = NULL, first_available = NULL,
      name = NULL)
    x <- V1beta2DeviceRequest$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `exactly`:

  [V1beta2ExactDeviceRequest](https://ian-flores.github.io/rk8s/reference/V1beta2ExactDeviceRequest.md).

- `first_available`:

  List of
  [V1beta2DeviceSubRequest](https://ian-flores.github.io/rk8s/reference/V1beta2DeviceSubRequest.md).

- `name`:

  String. Required.
