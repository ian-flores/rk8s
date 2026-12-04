# AppsV1Api

Typed client for the `AppsV1` operations of the Kubernetes API.

## Constructor


    api <- AppsV1Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources


    api$get_api_resources()

### list_controller_revision_for_all_namespaces()

List or watch objects of kind ControllerRevision


    api$list_controller_revision_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_daemon_set_for_all_namespaces()

List or watch objects of kind DaemonSet


    api$list_daemon_set_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_deployment_for_all_namespaces()

List or watch objects of kind Deployment


    api$list_deployment_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_namespaced_controller_revision()

List or watch objects of kind ControllerRevision


    api$list_namespaced_controller_revision(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_controller_revision()

Create a ControllerRevision


    api$create_namespaced_controller_revision(namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### delete_collection_namespaced_controller_revision()

Delete collection of ControllerRevision


    api$delete_collection_namespaced_controller_revision(namespace,
      pretty = NULL, continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_controller_revision()

Read the specified ControllerRevision


    api$read_namespaced_controller_revision(name, namespace, pretty = NULL)

### replace_namespaced_controller_revision()

Replace the specified ControllerRevision


    api$replace_namespaced_controller_revision(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_controller_revision()

Partially update the specified ControllerRevision


    api$patch_namespaced_controller_revision(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_namespaced_controller_revision()

Delete a ControllerRevision


    api$delete_namespaced_controller_revision(name, namespace,
      pretty = NULL, dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_namespaced_daemon_set()

List or watch objects of kind DaemonSet


    api$list_namespaced_daemon_set(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_daemon_set()

Create a DaemonSet


    api$create_namespaced_daemon_set(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_daemon_set()

Delete collection of DaemonSet


    api$delete_collection_namespaced_daemon_set(namespace, pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_daemon_set()

Read the specified DaemonSet


    api$read_namespaced_daemon_set(name, namespace, pretty = NULL)

### replace_namespaced_daemon_set()

Replace the specified DaemonSet


    api$replace_namespaced_daemon_set(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_namespaced_daemon_set()

Partially update the specified DaemonSet


    api$patch_namespaced_daemon_set(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_namespaced_daemon_set()

Delete a DaemonSet


    api$delete_namespaced_daemon_set(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_namespaced_daemon_set_status()

Read status of the specified DaemonSet


    api$read_namespaced_daemon_set_status(name, namespace, pretty = NULL)

### replace_namespaced_daemon_set_status()

Replace status of the specified DaemonSet


    api$replace_namespaced_daemon_set_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_daemon_set_status()

Partially update status of the specified DaemonSet


    api$patch_namespaced_daemon_set_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### list_namespaced_deployment()

List or watch objects of kind Deployment


    api$list_namespaced_deployment(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_deployment()

Create a Deployment


    api$create_namespaced_deployment(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_deployment()

Delete collection of Deployment


    api$delete_collection_namespaced_deployment(namespace, pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_deployment()

Read the specified Deployment


    api$read_namespaced_deployment(name, namespace, pretty = NULL)

### replace_namespaced_deployment()

Replace the specified Deployment


    api$replace_namespaced_deployment(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_namespaced_deployment()

Partially update the specified Deployment


    api$patch_namespaced_deployment(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_namespaced_deployment()

Delete a Deployment


    api$delete_namespaced_deployment(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_namespaced_deployment_scale()

Read scale of the specified Deployment


    api$read_namespaced_deployment_scale(name, namespace, pretty = NULL)

### replace_namespaced_deployment_scale()

Replace scale of the specified Deployment


    api$replace_namespaced_deployment_scale(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_deployment_scale()

Partially update scale of the specified Deployment


    api$patch_namespaced_deployment_scale(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### read_namespaced_deployment_status()

Read status of the specified Deployment


    api$read_namespaced_deployment_status(name, namespace, pretty = NULL)

### replace_namespaced_deployment_status()

Replace status of the specified Deployment


    api$replace_namespaced_deployment_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_deployment_status()

Partially update status of the specified Deployment


    api$patch_namespaced_deployment_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### list_namespaced_replica_set()

List or watch objects of kind ReplicaSet


    api$list_namespaced_replica_set(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_replica_set()

Create a ReplicaSet


    api$create_namespaced_replica_set(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_replica_set()

Delete collection of ReplicaSet


    api$delete_collection_namespaced_replica_set(namespace, pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_replica_set()

Read the specified ReplicaSet


    api$read_namespaced_replica_set(name, namespace, pretty = NULL)

### replace_namespaced_replica_set()

Replace the specified ReplicaSet


    api$replace_namespaced_replica_set(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_namespaced_replica_set()

Partially update the specified ReplicaSet


    api$patch_namespaced_replica_set(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_namespaced_replica_set()

Delete a ReplicaSet


    api$delete_namespaced_replica_set(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_namespaced_replica_set_scale()

Read scale of the specified ReplicaSet


    api$read_namespaced_replica_set_scale(name, namespace, pretty = NULL)

### replace_namespaced_replica_set_scale()

Replace scale of the specified ReplicaSet


    api$replace_namespaced_replica_set_scale(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_replica_set_scale()

Partially update scale of the specified ReplicaSet


    api$patch_namespaced_replica_set_scale(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### read_namespaced_replica_set_status()

Read status of the specified ReplicaSet


    api$read_namespaced_replica_set_status(name, namespace, pretty = NULL)

### replace_namespaced_replica_set_status()

Replace status of the specified ReplicaSet


    api$replace_namespaced_replica_set_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_replica_set_status()

Partially update status of the specified ReplicaSet


    api$patch_namespaced_replica_set_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### list_namespaced_stateful_set()

List or watch objects of kind StatefulSet


    api$list_namespaced_stateful_set(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_stateful_set()

Create a StatefulSet


    api$create_namespaced_stateful_set(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_stateful_set()

Delete collection of StatefulSet


    api$delete_collection_namespaced_stateful_set(namespace, pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_stateful_set()

Read the specified StatefulSet


    api$read_namespaced_stateful_set(name, namespace, pretty = NULL)

### replace_namespaced_stateful_set()

Replace the specified StatefulSet


    api$replace_namespaced_stateful_set(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_stateful_set()

Partially update the specified StatefulSet


    api$patch_namespaced_stateful_set(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_namespaced_stateful_set()

Delete a StatefulSet


    api$delete_namespaced_stateful_set(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_namespaced_stateful_set_scale()

Read scale of the specified StatefulSet


    api$read_namespaced_stateful_set_scale(name, namespace, pretty = NULL)

### replace_namespaced_stateful_set_scale()

Replace scale of the specified StatefulSet


    api$replace_namespaced_stateful_set_scale(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_stateful_set_scale()

Partially update scale of the specified StatefulSet


    api$patch_namespaced_stateful_set_scale(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### read_namespaced_stateful_set_status()

Read status of the specified StatefulSet


    api$read_namespaced_stateful_set_status(name, namespace, pretty = NULL)

### replace_namespaced_stateful_set_status()

Replace status of the specified StatefulSet


    api$replace_namespaced_stateful_set_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_stateful_set_status()

Partially update status of the specified StatefulSet


    api$patch_namespaced_stateful_set_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### list_replica_set_for_all_namespaces()

List or watch objects of kind ReplicaSet


    api$list_replica_set_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_stateful_set_for_all_namespaces()

List or watch objects of kind StatefulSet


    api$list_stateful_set_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_controller_revision_list_for_all_namespaces()

Watch individual changes to a list of ControllerRevision. deprecated:
use the 'watch' parameter with a list operation instead


    api$watch_controller_revision_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_daemon_set_list_for_all_namespaces()

Watch individual changes to a list of DaemonSet. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_daemon_set_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_deployment_list_for_all_namespaces()

Watch individual changes to a list of Deployment. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_deployment_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_namespaced_controller_revision_list()

Watch individual changes to a list of ControllerRevision. deprecated:
use the 'watch' parameter with a list operation instead


    api$watch_namespaced_controller_revision_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_controller_revision()

Watch changes to an object of kind ControllerRevision. deprecated: use
the 'watch' parameter with a list operation instead, filtered to a
single item with the 'fieldSelector' parameter


    api$watch_namespaced_controller_revision(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_daemon_set_list()

Watch individual changes to a list of DaemonSet. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_namespaced_daemon_set_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_daemon_set()

Watch changes to an object of kind DaemonSet. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter


    api$watch_namespaced_daemon_set(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_deployment_list()

Watch individual changes to a list of Deployment. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_namespaced_deployment_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_deployment()

Watch changes to an object of kind Deployment. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter


    api$watch_namespaced_deployment(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_replica_set_list()

Watch individual changes to a list of ReplicaSet. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_namespaced_replica_set_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_replica_set()

Watch changes to an object of kind ReplicaSet. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter


    api$watch_namespaced_replica_set(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_stateful_set_list()

Watch individual changes to a list of StatefulSet. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_namespaced_stateful_set_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_stateful_set()

Watch changes to an object of kind StatefulSet. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter


    api$watch_namespaced_stateful_set(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_replica_set_list_for_all_namespaces()

Watch individual changes to a list of ReplicaSet. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_replica_set_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_stateful_set_list_for_all_namespaces()

Watch individual changes to a list of StatefulSet. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_stateful_set_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)
