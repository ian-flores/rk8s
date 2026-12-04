# AuthorizationV1Api

Typed client for the `AuthorizationV1` operations of the Kubernetes API.

## Constructor


    api <- AuthorizationV1Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources


    api$get_api_resources()

### create_namespaced_local_subject_access_review()

Create a LocalSubjectAccessReview


    api$create_namespaced_local_subject_access_review(namespace, body,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      pretty = NULL)

### create_self_subject_access_review()

Create a SelfSubjectAccessReview


    api$create_self_subject_access_review(body, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, pretty = NULL)

### create_self_subject_rules_review()

Create a SelfSubjectRulesReview


    api$create_self_subject_rules_review(body, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, pretty = NULL)

### create_subject_access_review()

Create a SubjectAccessReview


    api$create_subject_access_review(body, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, pretty = NULL)
