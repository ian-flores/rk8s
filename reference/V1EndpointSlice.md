# V1EndpointSlice

EndpointSlice represents a set of service endpoints. Most EndpointSlices
are created by the EndpointSlice controller to represent the Pods
selected by Service objects. For a given service there may be multiple
EndpointSlice objects which must be joined to produce the full set of
endpoints; you can find all of the slices for a given service by listing
EndpointSlices in the service's namespace whose
\`kubernetes.io/service-name\` label contains the service's name.

## Constructor


    V1EndpointSlice$new(address_type = NULL, api_version = NULL,
      endpoints = NULL, kind = NULL, metadata = NULL, ports = NULL)
    x <- V1EndpointSlice$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `address_type`:

  String. Required.

- `api_version`:

  String.

- `endpoints`:

  List of
  [V1Endpoint](https://ian-flores.github.io/rk8s/reference/V1Endpoint.md).

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `ports`:

  List of
  [DiscoveryV1EndpointPort](https://ian-flores.github.io/rk8s/reference/DiscoveryV1EndpointPort.md).
