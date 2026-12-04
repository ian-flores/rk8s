# V1ServerAddressByClientCIDR

ServerAddressByClientCIDR helps the client to determine the server
address that they should use, depending on the clientCIDR that they
match.

## Constructor


    V1ServerAddressByClientCIDR$new(client_cidr = NULL,
      server_address = NULL)
    x <- V1ServerAddressByClientCIDR$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `client_cidr`:

  String. Required.

- `server_address`:

  String. Required.
