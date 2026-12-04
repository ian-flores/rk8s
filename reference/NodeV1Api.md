# NodeV1Api

Typed client for the `NodeV1` operations of the Kubernetes API.

## Constructor


    api <- NodeV1Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources


    api$get_api_resources()

### list_runtime_class()

List or watch objects of kind RuntimeClass


    api$list_runtime_class(pretty = NULL, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### create_runtime_class()

Create a RuntimeClass


    api$create_runtime_class(body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### delete_collection_runtime_class()

Delete collection of RuntimeClass


    api$delete_collection_runtime_class(pretty = NULL, continue = NULL,
      dry_run = NULL, field_selector = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_runtime_class()

Read the specified RuntimeClass


    api$read_runtime_class(name, pretty = NULL)

### replace_runtime_class()

Replace the specified RuntimeClass


    api$replace_runtime_class(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### patch_runtime_class()

Partially update the specified RuntimeClass


    api$patch_runtime_class(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_runtime_class()

Delete a RuntimeClass


    api$delete_runtime_class(name, pretty = NULL, dry_run = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### watch_runtime_class_list()

Watch individual changes to a list of RuntimeClass. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_runtime_class_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_runtime_class()

Watch changes to an object of kind RuntimeClass. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter


    api$watch_runtime_class(name, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)
