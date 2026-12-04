# V1APIVersions

APIVersions lists the versions that are available, to allow clients to
discover the API at /api, which is the root path of the legacy v1 API.

## Constructor


    V1APIVersions$new(api_version = NULL, kind = NULL,
      server_address_by_client_cid_rs = NULL, versions = NULL)
    x <- V1APIVersions$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `server_address_by_client_cid_rs`:

  List of
  [V1ServerAddressByClientCIDR](https://ian-flores.github.io/rk8s/reference/V1ServerAddressByClientCIDR.md).
  Required.

- `versions`:

  List of strings. Required.
