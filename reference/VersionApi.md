# VersionApi

Typed client for the `Version` operations of the Kubernetes API.

## Constructor


    api <- VersionApi$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_code_version()

Get the version information for this server


    api$get_code_version()
