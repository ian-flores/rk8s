# DiscoveryV1Api

Typed client for the `DiscoveryV1` operations of the Kubernetes API.

## Constructor


    api <- DiscoveryV1Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources


    api$get_api_resources()

### list_endpoint_slice_for_all_namespaces()

List or watch objects of kind EndpointSlice


    api$list_endpoint_slice_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_namespaced_endpoint_slice()

List or watch objects of kind EndpointSlice


    api$list_namespaced_endpoint_slice(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_endpoint_slice()

Create an EndpointSlice


    api$create_namespaced_endpoint_slice(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_endpoint_slice()

Delete collection of EndpointSlice


    api$delete_collection_namespaced_endpoint_slice(namespace,
      pretty = NULL, continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_endpoint_slice()

Read the specified EndpointSlice


    api$read_namespaced_endpoint_slice(name, namespace, pretty = NULL)

### replace_namespaced_endpoint_slice()

Replace the specified EndpointSlice


    api$replace_namespaced_endpoint_slice(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_endpoint_slice()

Partially update the specified EndpointSlice


    api$patch_namespaced_endpoint_slice(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_namespaced_endpoint_slice()

Delete an EndpointSlice


    api$delete_namespaced_endpoint_slice(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### watch_endpoint_slice_list_for_all_namespaces()

Watch individual changes to a list of EndpointSlice. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_endpoint_slice_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_namespaced_endpoint_slice_list()

Watch individual changes to a list of EndpointSlice. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_namespaced_endpoint_slice_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_endpoint_slice()

Watch changes to an object of kind EndpointSlice. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter


    api$watch_namespaced_endpoint_slice(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)
