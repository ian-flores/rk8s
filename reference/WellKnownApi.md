# WellKnownApi

Typed client for the `WellKnown` operations of the Kubernetes API.

## Constructor


    api <- WellKnownApi$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_service_account_issuer_open_id_configuration()

Get service account issuer OpenID configuration, also known as the 'OIDC
discovery doc'


    api$get_service_account_issuer_open_id_configuration()
