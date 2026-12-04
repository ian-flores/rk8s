# LifecycleV1alpha1Api

Typed client for the `LifecycleV1alpha1` operations of the Kubernetes
API.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    api <- LifecycleV1alpha1Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources. Added in Kubernetes 1.37.


    api$get_api_resources()

### list_eviction_request_for_all_namespaces()

List or watch objects of kind EvictionRequest. Added in Kubernetes 1.37.


    api$list_eviction_request_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_eviction_for_all_namespaces()

List or watch objects of kind Eviction. Added in Kubernetes 1.37.


    api$list_eviction_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_namespaced_eviction_request()

List or watch objects of kind EvictionRequest. Added in Kubernetes 1.37.


    api$list_namespaced_eviction_request(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_eviction_request()

Create an EvictionRequest. Added in Kubernetes 1.37.


    api$create_namespaced_eviction_request(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_eviction_request()

Delete collection of EvictionRequest. Added in Kubernetes 1.37.


    api$delete_collection_namespaced_eviction_request(namespace,
      pretty = NULL, continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_eviction_request()

Read the specified EvictionRequest. Added in Kubernetes 1.37.


    api$read_namespaced_eviction_request(name, namespace, pretty = NULL)

### replace_namespaced_eviction_request()

Replace the specified EvictionRequest. Added in Kubernetes 1.37.


    api$replace_namespaced_eviction_request(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_eviction_request()

Partially update the specified EvictionRequest. Added in Kubernetes
1.37.


    api$patch_namespaced_eviction_request(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_namespaced_eviction_request()

Delete an EvictionRequest. Added in Kubernetes 1.37.


    api$delete_namespaced_eviction_request(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_namespaced_eviction_request_status()

Read status of the specified EvictionRequest. Added in Kubernetes 1.37.


    api$read_namespaced_eviction_request_status(name, namespace,
      pretty = NULL)

### replace_namespaced_eviction_request_status()

Replace status of the specified EvictionRequest. Added in Kubernetes
1.37.


    api$replace_namespaced_eviction_request_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_eviction_request_status()

Partially update status of the specified EvictionRequest. Added in
Kubernetes 1.37.


    api$patch_namespaced_eviction_request_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### list_namespaced_eviction()

List or watch objects of kind Eviction. Added in Kubernetes 1.37.


    api$list_namespaced_eviction(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_eviction()

Create an Eviction. Added in Kubernetes 1.37.


    api$create_namespaced_eviction(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_eviction()

Delete collection of Eviction. Added in Kubernetes 1.37.


    api$delete_collection_namespaced_eviction(namespace, pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_eviction()

Read the specified Eviction. Added in Kubernetes 1.37.


    api$read_namespaced_eviction(name, namespace, pretty = NULL)

### replace_namespaced_eviction()

Replace the specified Eviction. Added in Kubernetes 1.37.


    api$replace_namespaced_eviction(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_namespaced_eviction()

Partially update the specified Eviction. Added in Kubernetes 1.37.


    api$patch_namespaced_eviction(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_namespaced_eviction()

Delete an Eviction. Added in Kubernetes 1.37.


    api$delete_namespaced_eviction(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_namespaced_eviction_status()

Read status of the specified Eviction. Added in Kubernetes 1.37.


    api$read_namespaced_eviction_status(name, namespace, pretty = NULL)

### replace_namespaced_eviction_status()

Replace status of the specified Eviction. Added in Kubernetes 1.37.


    api$replace_namespaced_eviction_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_eviction_status()

Partially update status of the specified Eviction. Added in Kubernetes
1.37.


    api$patch_namespaced_eviction_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### watch_eviction_request_list_for_all_namespaces()

Watch individual changes to a list of EvictionRequest. deprecated: use
the 'watch' parameter with a list operation instead. Added in Kubernetes
1.37.


    api$watch_eviction_request_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_eviction_list_for_all_namespaces()

Watch individual changes to a list of Eviction. deprecated: use the
'watch' parameter with a list operation instead. Added in Kubernetes
1.37.


    api$watch_eviction_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_namespaced_eviction_request_list()

Watch individual changes to a list of EvictionRequest. deprecated: use
the 'watch' parameter with a list operation instead. Added in Kubernetes
1.37.


    api$watch_namespaced_eviction_request_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_eviction_request()

Watch changes to an object of kind EvictionRequest. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter. Added in Kubernetes 1.37.


    api$watch_namespaced_eviction_request(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_eviction_list()

Watch individual changes to a list of Eviction. deprecated: use the
'watch' parameter with a list operation instead. Added in Kubernetes
1.37.


    api$watch_namespaced_eviction_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_eviction()

Watch changes to an object of kind Eviction. deprecated: use the 'watch'
parameter with a list operation instead, filtered to a single item with
the 'fieldSelector' parameter. Added in Kubernetes 1.37.


    api$watch_namespaced_eviction(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)
