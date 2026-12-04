# ResourceV1alpha3Api

Typed client for the `ResourceV1alpha3` operations of the Kubernetes
API.

## Details

Added in Kubernetes 1.31; clusters on older releases don't serve it.

## Constructor


    api <- ResourceV1alpha3Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources. Added in Kubernetes 1.31.


    api$get_api_resources()

### list_device_taint_rule()

List or watch objects of kind DeviceTaintRule. Added in Kubernetes 1.33.


    api$list_device_taint_rule(pretty = NULL, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### create_device_taint_rule()

Create a DeviceTaintRule. Added in Kubernetes 1.33.


    api$create_device_taint_rule(body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### delete_collection_device_taint_rule()

Delete collection of DeviceTaintRule. Added in Kubernetes 1.33.


    api$delete_collection_device_taint_rule(pretty = NULL, continue = NULL,
      dry_run = NULL, field_selector = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_device_taint_rule()

Read the specified DeviceTaintRule. Added in Kubernetes 1.33.


    api$read_device_taint_rule(name, pretty = NULL)

### replace_device_taint_rule()

Replace the specified DeviceTaintRule. Added in Kubernetes 1.33.


    api$replace_device_taint_rule(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### patch_device_taint_rule()

Partially update the specified DeviceTaintRule. Added in Kubernetes
1.33.


    api$patch_device_taint_rule(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_device_taint_rule()

Delete a DeviceTaintRule. Added in Kubernetes 1.33.


    api$delete_device_taint_rule(name, pretty = NULL, dry_run = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_device_taint_rule_status()

Read status of the specified DeviceTaintRule. Added in Kubernetes 1.35.


    api$read_device_taint_rule_status(name, pretty = NULL)

### replace_device_taint_rule_status()

Replace status of the specified DeviceTaintRule. Added in Kubernetes
1.35.


    api$replace_device_taint_rule_status(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_device_taint_rule_status()

Partially update status of the specified DeviceTaintRule. Added in
Kubernetes 1.35.


    api$patch_device_taint_rule_status(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### list_resource_pool_status_request()

List or watch objects of kind ResourcePoolStatusRequest. Added in
Kubernetes 1.36.


    api$list_resource_pool_status_request(pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_resource_pool_status_request()

Create a ResourcePoolStatusRequest. Added in Kubernetes 1.36.


    api$create_resource_pool_status_request(body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_resource_pool_status_request()

Delete collection of ResourcePoolStatusRequest. Added in Kubernetes
1.36.


    api$delete_collection_resource_pool_status_request(pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_resource_pool_status_request()

Read the specified ResourcePoolStatusRequest. Added in Kubernetes 1.36.


    api$read_resource_pool_status_request(name, pretty = NULL)

### replace_resource_pool_status_request()

Replace the specified ResourcePoolStatusRequest. Added in Kubernetes
1.36.


    api$replace_resource_pool_status_request(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_resource_pool_status_request()

Partially update the specified ResourcePoolStatusRequest. Added in
Kubernetes 1.36.


    api$patch_resource_pool_status_request(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_resource_pool_status_request()

Delete a ResourcePoolStatusRequest. Added in Kubernetes 1.36.


    api$delete_resource_pool_status_request(name, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_resource_pool_status_request_status()

Read status of the specified ResourcePoolStatusRequest. Added in
Kubernetes 1.36.


    api$read_resource_pool_status_request_status(name, pretty = NULL)

### replace_resource_pool_status_request_status()

Replace status of the specified ResourcePoolStatusRequest. Added in
Kubernetes 1.36.


    api$replace_resource_pool_status_request_status(name, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_resource_pool_status_request_status()

Partially update status of the specified ResourcePoolStatusRequest.
Added in Kubernetes 1.36.


    api$patch_resource_pool_status_request_status(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### watch_device_taint_rule_list()

Watch individual changes to a list of DeviceTaintRule. deprecated: use
the 'watch' parameter with a list operation instead. Added in Kubernetes
1.33.


    api$watch_device_taint_rule_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_device_taint_rule()

Watch changes to an object of kind DeviceTaintRule. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter. Added in Kubernetes 1.33.


    api$watch_device_taint_rule(name, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_resource_pool_status_request_list()

Watch individual changes to a list of ResourcePoolStatusRequest.
deprecated: use the 'watch' parameter with a list operation instead.
Added in Kubernetes 1.36.


    api$watch_resource_pool_status_request_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_resource_pool_status_request()

Watch changes to an object of kind ResourcePoolStatusRequest.
deprecated: use the 'watch' parameter with a list operation instead,
filtered to a single item with the 'fieldSelector' parameter. Added in
Kubernetes 1.36.


    api$watch_resource_pool_status_request(name,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)
