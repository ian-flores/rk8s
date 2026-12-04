# V1beta1DeviceSubRequest

DeviceSubRequest describes a request for device provided in the
claim.spec.devices.requests.firstAvailable array. Each is typically a
request for a single resource like a device, but can also ask for
several identical devices.

## Details

DeviceSubRequest is similar to Request, but doesn't expose the
AdminAccess or FirstAvailable fields, as those can only be set on the
top-level request. AdminAccess is not supported for requests with a
prioritized list, and recursive FirstAvailable fields are not supported.

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta1DeviceSubRequest$new(allocation_mode = NULL, capacity = NULL,
      count = NULL, derived_attributes = NULL, device_class_name = NULL,
      name = NULL, selectors = NULL, tolerations = NULL)
    x <- V1beta1DeviceSubRequest$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `allocation_mode`:

  String.

- `capacity`:

  [V1beta1CapacityRequirements](https://ian-flores.github.io/rk8s/reference/V1beta1CapacityRequirements.md).

- `count`:

  Integer.

- `derived_attributes`:

  List of
  [V1beta1DeviceDerivedAttribute](https://ian-flores.github.io/rk8s/reference/V1beta1DeviceDerivedAttribute.md).

- `device_class_name`:

  String. Required.

- `name`:

  String. Required.

- `selectors`:

  List of
  [V1beta1DeviceSelector](https://ian-flores.github.io/rk8s/reference/V1beta1DeviceSelector.md).

- `tolerations`:

  List of
  [V1beta1DeviceToleration](https://ian-flores.github.io/rk8s/reference/V1beta1DeviceToleration.md).
