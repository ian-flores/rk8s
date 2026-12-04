# LifecycleApi

Typed client for the `Lifecycle` operations of the Kubernetes API.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    api <- LifecycleApi$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_group()

Get information of a group. Added in Kubernetes 1.37.


    api$get_api_group()
