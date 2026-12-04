# OpenidApi

Typed client for the `Openid` operations of the Kubernetes API.

## Constructor


    api <- OpenidApi$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_service_account_issuer_open_id_keyset()

Get service account issuer OpenID JSON Web Key Set (contains public
token verification keys)


    api$get_service_account_issuer_open_id_keyset()
