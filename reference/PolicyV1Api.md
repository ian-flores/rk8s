# PolicyV1Api

Typed client for the `PolicyV1` operations of the Kubernetes API.

## Constructor


    api <- PolicyV1Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources


    api$get_api_resources()

### list_namespaced_pod_disruption_budget()

List or watch objects of kind PodDisruptionBudget


    api$list_namespaced_pod_disruption_budget(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_pod_disruption_budget()

Create a PodDisruptionBudget


    api$create_namespaced_pod_disruption_budget(namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### delete_collection_namespaced_pod_disruption_budget()

Delete collection of PodDisruptionBudget


    api$delete_collection_namespaced_pod_disruption_budget(namespace,
      pretty = NULL, continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_pod_disruption_budget()

Read the specified PodDisruptionBudget


    api$read_namespaced_pod_disruption_budget(name, namespace,
      pretty = NULL)

### replace_namespaced_pod_disruption_budget()

Replace the specified PodDisruptionBudget


    api$replace_namespaced_pod_disruption_budget(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_pod_disruption_budget()

Partially update the specified PodDisruptionBudget


    api$patch_namespaced_pod_disruption_budget(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_namespaced_pod_disruption_budget()

Delete a PodDisruptionBudget


    api$delete_namespaced_pod_disruption_budget(name, namespace,
      pretty = NULL, dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_namespaced_pod_disruption_budget_status()

Read status of the specified PodDisruptionBudget


    api$read_namespaced_pod_disruption_budget_status(name, namespace,
      pretty = NULL)

### replace_namespaced_pod_disruption_budget_status()

Replace status of the specified PodDisruptionBudget


    api$replace_namespaced_pod_disruption_budget_status(name, namespace,
      body, pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_pod_disruption_budget_status()

Partially update status of the specified PodDisruptionBudget


    api$patch_namespaced_pod_disruption_budget_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### list_pod_disruption_budget_for_all_namespaces()

List or watch objects of kind PodDisruptionBudget


    api$list_pod_disruption_budget_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_namespaced_pod_disruption_budget_list()

Watch individual changes to a list of PodDisruptionBudget. deprecated:
use the 'watch' parameter with a list operation instead


    api$watch_namespaced_pod_disruption_budget_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_pod_disruption_budget()

Watch changes to an object of kind PodDisruptionBudget. deprecated: use
the 'watch' parameter with a list operation instead, filtered to a
single item with the 'fieldSelector' parameter


    api$watch_namespaced_pod_disruption_budget(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_pod_disruption_budget_list_for_all_namespaces()

Watch individual changes to a list of PodDisruptionBudget. deprecated:
use the 'watch' parameter with a list operation instead


    api$watch_pod_disruption_budget_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)
