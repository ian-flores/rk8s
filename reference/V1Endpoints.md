# V1Endpoints

Endpoints is a collection of endpoints that implement the actual
service. Example:

## Details

Name: "mysvc", Subsets: { Addresses: \[{"ip": "10.10.1.1"}, {"ip":
"10.10.2.2"}, Ports: {"name": "a", "port": 8675}, {"name": "b", "port":
309} }, { Addresses: {"ip": "10.10.3.3"}, Ports: {"name": "a", "port":
93}, {"name": "b", "port": 76} }, \]

Endpoints is a legacy API and does not contain information about all
Service features. Use discoveryv1.EndpointSlice for complete information
about Service endpoints.

Deprecated: This API is deprecated in v1.33+. Use
discoveryv1.EndpointSlice.

## Constructor


    V1Endpoints$new(api_version = NULL, kind = NULL, metadata = NULL,
      subsets = NULL)
    x <- V1Endpoints$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `subsets`:

  List of
  [V1EndpointSubset](https://ian-flores.github.io/rk8s/reference/V1EndpointSubset.md).
