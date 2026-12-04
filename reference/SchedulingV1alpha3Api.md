# SchedulingV1alpha3Api

Typed client for the `SchedulingV1alpha3` operations of the Kubernetes
API.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    api <- SchedulingV1alpha3Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources. Added in Kubernetes 1.37.


    api$get_api_resources()

### list_composite_pod_group_for_all_namespaces()

List or watch objects of kind CompositePodGroup. Added in Kubernetes
1.37.


    api$list_composite_pod_group_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_namespaced_composite_pod_group()

List or watch objects of kind CompositePodGroup. Added in Kubernetes
1.37.


    api$list_namespaced_composite_pod_group(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_composite_pod_group()

Create a CompositePodGroup. Added in Kubernetes 1.37.


    api$create_namespaced_composite_pod_group(namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### delete_collection_namespaced_composite_pod_group()

Delete collection of CompositePodGroup. Added in Kubernetes 1.37.


    api$delete_collection_namespaced_composite_pod_group(namespace,
      pretty = NULL, continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_composite_pod_group()

Read the specified CompositePodGroup. Added in Kubernetes 1.37.


    api$read_namespaced_composite_pod_group(name, namespace, pretty = NULL)

### replace_namespaced_composite_pod_group()

Replace the specified CompositePodGroup. Added in Kubernetes 1.37.


    api$replace_namespaced_composite_pod_group(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_composite_pod_group()

Partially update the specified CompositePodGroup. Added in Kubernetes
1.37.


    api$patch_namespaced_composite_pod_group(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_namespaced_composite_pod_group()

Delete a CompositePodGroup. Added in Kubernetes 1.37.


    api$delete_namespaced_composite_pod_group(name, namespace,
      pretty = NULL, dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_namespaced_composite_pod_group_status()

Read status of the specified CompositePodGroup. Added in Kubernetes
1.37.


    api$read_namespaced_composite_pod_group_status(name, namespace,
      pretty = NULL)

### replace_namespaced_composite_pod_group_status()

Replace status of the specified CompositePodGroup. Added in Kubernetes
1.37.


    api$replace_namespaced_composite_pod_group_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_composite_pod_group_status()

Partially update status of the specified CompositePodGroup. Added in
Kubernetes 1.37.


    api$patch_namespaced_composite_pod_group_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### list_namespaced_pod_group()

List or watch objects of kind PodGroup. Added in Kubernetes 1.37.


    api$list_namespaced_pod_group(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_pod_group()

Create a PodGroup. Added in Kubernetes 1.37.


    api$create_namespaced_pod_group(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_pod_group()

Delete collection of PodGroup. Added in Kubernetes 1.37.


    api$delete_collection_namespaced_pod_group(namespace, pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_pod_group()

Read the specified PodGroup. Added in Kubernetes 1.37.


    api$read_namespaced_pod_group(name, namespace, pretty = NULL)

### replace_namespaced_pod_group()

Replace the specified PodGroup. Added in Kubernetes 1.37.


    api$replace_namespaced_pod_group(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_namespaced_pod_group()

Partially update the specified PodGroup. Added in Kubernetes 1.37.


    api$patch_namespaced_pod_group(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_namespaced_pod_group()

Delete a PodGroup. Added in Kubernetes 1.37.


    api$delete_namespaced_pod_group(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_namespaced_pod_group_status()

Read status of the specified PodGroup. Added in Kubernetes 1.37.


    api$read_namespaced_pod_group_status(name, namespace, pretty = NULL)

### replace_namespaced_pod_group_status()

Replace status of the specified PodGroup. Added in Kubernetes 1.37.


    api$replace_namespaced_pod_group_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_pod_group_status()

Partially update status of the specified PodGroup. Added in Kubernetes
1.37.


    api$patch_namespaced_pod_group_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### list_namespaced_workload()

List or watch objects of kind Workload. Added in Kubernetes 1.37.


    api$list_namespaced_workload(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_workload()

Create a Workload. Added in Kubernetes 1.37.


    api$create_namespaced_workload(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_workload()

Delete collection of Workload. Added in Kubernetes 1.37.


    api$delete_collection_namespaced_workload(namespace, pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_workload()

Read the specified Workload. Added in Kubernetes 1.37.


    api$read_namespaced_workload(name, namespace, pretty = NULL)

### replace_namespaced_workload()

Replace the specified Workload. Added in Kubernetes 1.37.


    api$replace_namespaced_workload(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_namespaced_workload()

Partially update the specified Workload. Added in Kubernetes 1.37.


    api$patch_namespaced_workload(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_namespaced_workload()

Delete a Workload. Added in Kubernetes 1.37.


    api$delete_namespaced_workload(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_pod_group_for_all_namespaces()

List or watch objects of kind PodGroup. Added in Kubernetes 1.37.


    api$list_pod_group_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_composite_pod_group_list_for_all_namespaces()

Watch individual changes to a list of CompositePodGroup. deprecated: use
the 'watch' parameter with a list operation instead. Added in Kubernetes
1.37.


    api$watch_composite_pod_group_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_namespaced_composite_pod_group_list()

Watch individual changes to a list of CompositePodGroup. deprecated: use
the 'watch' parameter with a list operation instead. Added in Kubernetes
1.37.


    api$watch_namespaced_composite_pod_group_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_composite_pod_group()

Watch changes to an object of kind CompositePodGroup. deprecated: use
the 'watch' parameter with a list operation instead, filtered to a
single item with the 'fieldSelector' parameter. Added in Kubernetes
1.37.


    api$watch_namespaced_composite_pod_group(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_pod_group_list()

Watch individual changes to a list of PodGroup. deprecated: use the
'watch' parameter with a list operation instead. Added in Kubernetes
1.37.


    api$watch_namespaced_pod_group_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_pod_group()

Watch changes to an object of kind PodGroup. deprecated: use the 'watch'
parameter with a list operation instead, filtered to a single item with
the 'fieldSelector' parameter. Added in Kubernetes 1.37.


    api$watch_namespaced_pod_group(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_workload_list()

Watch individual changes to a list of Workload. deprecated: use the
'watch' parameter with a list operation instead. Added in Kubernetes
1.37.


    api$watch_namespaced_workload_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_workload()

Watch changes to an object of kind Workload. deprecated: use the 'watch'
parameter with a list operation instead, filtered to a single item with
the 'fieldSelector' parameter. Added in Kubernetes 1.37.


    api$watch_namespaced_workload(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_pod_group_list_for_all_namespaces()

Watch individual changes to a list of PodGroup. deprecated: use the
'watch' parameter with a list operation instead. Added in Kubernetes
1.37.


    api$watch_pod_group_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_workload_list_for_all_namespaces()

Watch individual changes to a list of Workload. deprecated: use the
'watch' parameter with a list operation instead. Added in Kubernetes
1.37.


    api$watch_workload_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_workload_for_all_namespaces()

List or watch objects of kind Workload. Added in Kubernetes 1.37.


    api$list_workload_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)
