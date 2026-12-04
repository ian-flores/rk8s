# ApisApi

Typed client for the `Apis` operations of the Kubernetes API.

## Constructor


    api <- ApisApi$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_versions()

Get available API versions


    api$get_api_versions()
