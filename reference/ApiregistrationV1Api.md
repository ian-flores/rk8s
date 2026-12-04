# ApiregistrationV1Api

Typed client for the `ApiregistrationV1` operations of the Kubernetes
API.

## Constructor


    api <- ApiregistrationV1Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources


    api$get_api_resources()

### list_api_service()

List or watch objects of kind APIService


    api$list_api_service(pretty = NULL, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### create_api_service()

Create an APIService


    api$create_api_service(body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### delete_collection_api_service()

Delete collection of APIService


    api$delete_collection_api_service(pretty = NULL, continue = NULL,
      dry_run = NULL, field_selector = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_api_service()

Read the specified APIService


    api$read_api_service(name, pretty = NULL)

### replace_api_service()

Replace the specified APIService


    api$replace_api_service(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### patch_api_service()

Partially update the specified APIService


    api$patch_api_service(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_api_service()

Delete an APIService


    api$delete_api_service(name, pretty = NULL, dry_run = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_api_service_status()

Read status of the specified APIService


    api$read_api_service_status(name, pretty = NULL)

### replace_api_service_status()

Replace status of the specified APIService


    api$replace_api_service_status(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_api_service_status()

Partially update status of the specified APIService


    api$patch_api_service_status(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### watch_api_service_list()

Watch individual changes to a list of APIService. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_api_service_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_api_service()

Watch changes to an object of kind APIService. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter


    api$watch_api_service(name, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)
