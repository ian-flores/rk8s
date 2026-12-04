# V1EndpointSubset

EndpointSubset is a group of addresses with a common set of ports. The
expanded set of endpoints is the Cartesian product of Addresses x Ports.
For example, given:

## Details

{ Addresses: {"ip": "10.10.1.1"}, {"ip": "10.10.2.2"}, Ports: {"name":
"a", "port": 8675}, {"name": "b", "port": 309} }

The resulting set of endpoints can be viewed as:

a: 10.10.1.1:8675, 10.10.2.2:8675 , b: 10.10.1.1:309, 10.10.2.2:309

Deprecated: This API is deprecated in v1.33+.

## Constructor


    V1EndpointSubset$new(addresses = NULL, not_ready_addresses = NULL,
      ports = NULL)
    x <- V1EndpointSubset$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `addresses`:

  List of
  [V1EndpointAddress](https://ian-flores.github.io/rk8s/reference/V1EndpointAddress.md).

- `not_ready_addresses`:

  List of
  [V1EndpointAddress](https://ian-flores.github.io/rk8s/reference/V1EndpointAddress.md).

- `ports`:

  List of
  [CoreV1EndpointPort](https://ian-flores.github.io/rk8s/reference/CoreV1EndpointPort.md).
