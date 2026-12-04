# AuthenticationV1Api

Typed client for the `AuthenticationV1` operations of the Kubernetes
API.

## Constructor


    api <- AuthenticationV1Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources


    api$get_api_resources()

### create_self_subject_review()

Create a SelfSubjectReview. Added in Kubernetes 1.28.


    api$create_self_subject_review(body, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, pretty = NULL)

### create_token_review()

Create a TokenReview


    api$create_token_review(body, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, pretty = NULL)
