# V1APIGroup

APIGroup contains the name, the supported versions, and the preferred
version of a group.

## Constructor


    V1APIGroup$new(api_version = NULL, kind = NULL, name = NULL,
      preferred_version = NULL, server_address_by_client_cid_rs = NULL,
      versions = NULL)
    x <- V1APIGroup$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `name`:

  String. Required.

- `preferred_version`:

  [V1GroupVersionForDiscovery](https://ian-flores.github.io/rk8s/reference/V1GroupVersionForDiscovery.md).

- `server_address_by_client_cid_rs`:

  List of
  [V1ServerAddressByClientCIDR](https://ian-flores.github.io/rk8s/reference/V1ServerAddressByClientCIDR.md).

- `versions`:

  List of
  [V1GroupVersionForDiscovery](https://ian-flores.github.io/rk8s/reference/V1GroupVersionForDiscovery.md).
  Required.
