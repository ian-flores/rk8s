# AutoscalingV2Api

Typed client for the `AutoscalingV2` operations of the Kubernetes API.

## Constructor


    api <- AutoscalingV2Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources


    api$get_api_resources()

### list_horizontal_pod_autoscaler_for_all_namespaces()

List or watch objects of kind HorizontalPodAutoscaler


    api$list_horizontal_pod_autoscaler_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_namespaced_horizontal_pod_autoscaler()

List or watch objects of kind HorizontalPodAutoscaler


    api$list_namespaced_horizontal_pod_autoscaler(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_horizontal_pod_autoscaler()

Create a HorizontalPodAutoscaler


    api$create_namespaced_horizontal_pod_autoscaler(namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### delete_collection_namespaced_horizontal_pod_autoscaler()

Delete collection of HorizontalPodAutoscaler


    api$delete_collection_namespaced_horizontal_pod_autoscaler(namespace,
      pretty = NULL, continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_horizontal_pod_autoscaler()

Read the specified HorizontalPodAutoscaler


    api$read_namespaced_horizontal_pod_autoscaler(name, namespace,
      pretty = NULL)

### replace_namespaced_horizontal_pod_autoscaler()

Replace the specified HorizontalPodAutoscaler


    api$replace_namespaced_horizontal_pod_autoscaler(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_horizontal_pod_autoscaler()

Partially update the specified HorizontalPodAutoscaler


    api$patch_namespaced_horizontal_pod_autoscaler(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_namespaced_horizontal_pod_autoscaler()

Delete a HorizontalPodAutoscaler


    api$delete_namespaced_horizontal_pod_autoscaler(name, namespace,
      pretty = NULL, dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_namespaced_horizontal_pod_autoscaler_status()

Read status of the specified HorizontalPodAutoscaler


    api$read_namespaced_horizontal_pod_autoscaler_status(name, namespace,
      pretty = NULL)

### replace_namespaced_horizontal_pod_autoscaler_status()

Replace status of the specified HorizontalPodAutoscaler


    api$replace_namespaced_horizontal_pod_autoscaler_status(name, namespace,
      body, pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_horizontal_pod_autoscaler_status()

Partially update status of the specified HorizontalPodAutoscaler


    api$patch_namespaced_horizontal_pod_autoscaler_status(name, namespace,
      body, pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### watch_horizontal_pod_autoscaler_list_for_all_namespaces()

Watch individual changes to a list of HorizontalPodAutoscaler.
deprecated: use the 'watch' parameter with a list operation instead


    api$watch_horizontal_pod_autoscaler_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_namespaced_horizontal_pod_autoscaler_list()

Watch individual changes to a list of HorizontalPodAutoscaler.
deprecated: use the 'watch' parameter with a list operation instead


    api$watch_namespaced_horizontal_pod_autoscaler_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_horizontal_pod_autoscaler()

Watch changes to an object of kind HorizontalPodAutoscaler. deprecated:
use the 'watch' parameter with a list operation instead, filtered to a
single item with the 'fieldSelector' parameter


    api$watch_namespaced_horizontal_pod_autoscaler(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)
