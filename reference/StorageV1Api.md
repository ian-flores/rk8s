# StorageV1Api

Typed client for the `StorageV1` operations of the Kubernetes API.

## Constructor


    api <- StorageV1Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources


    api$get_api_resources()

### list_csi_driver()

List or watch objects of kind CSIDriver


    api$list_csi_driver(pretty = NULL, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### create_csi_driver()

Create a CSIDriver


    api$create_csi_driver(body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### delete_collection_csi_driver()

Delete collection of CSIDriver


    api$delete_collection_csi_driver(pretty = NULL, continue = NULL,
      dry_run = NULL, field_selector = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_csi_driver()

Read the specified CSIDriver


    api$read_csi_driver(name, pretty = NULL)

### replace_csi_driver()

Replace the specified CSIDriver


    api$replace_csi_driver(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### patch_csi_driver()

Partially update the specified CSIDriver


    api$patch_csi_driver(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_csi_driver()

Delete a CSIDriver


    api$delete_csi_driver(name, pretty = NULL, dry_run = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_csi_node()

List or watch objects of kind CSINode


    api$list_csi_node(pretty = NULL, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### create_csi_node()

Create a CSINode


    api$create_csi_node(body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### delete_collection_csi_node()

Delete collection of CSINode


    api$delete_collection_csi_node(pretty = NULL, continue = NULL,
      dry_run = NULL, field_selector = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_csi_node()

Read the specified CSINode


    api$read_csi_node(name, pretty = NULL)

### replace_csi_node()

Replace the specified CSINode


    api$replace_csi_node(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### patch_csi_node()

Partially update the specified CSINode


    api$patch_csi_node(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_csi_node()

Delete a CSINode


    api$delete_csi_node(name, pretty = NULL, dry_run = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_csi_node_status()

Read status of the specified CSINode. Added in Kubernetes 1.37.


    api$read_csi_node_status(name, pretty = NULL)

### replace_csi_node_status()

Replace status of the specified CSINode. Added in Kubernetes 1.37.


    api$replace_csi_node_status(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### patch_csi_node_status()

Partially update status of the specified CSINode. Added in Kubernetes
1.37.


    api$patch_csi_node_status(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### list_csi_storage_capacity_for_all_namespaces()

List or watch objects of kind CSIStorageCapacity


    api$list_csi_storage_capacity_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_namespaced_csi_storage_capacity()

List or watch objects of kind CSIStorageCapacity


    api$list_namespaced_csi_storage_capacity(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_csi_storage_capacity()

Create a CSIStorageCapacity


    api$create_namespaced_csi_storage_capacity(namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### delete_collection_namespaced_csi_storage_capacity()

Delete collection of CSIStorageCapacity


    api$delete_collection_namespaced_csi_storage_capacity(namespace,
      pretty = NULL, continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_csi_storage_capacity()

Read the specified CSIStorageCapacity


    api$read_namespaced_csi_storage_capacity(name, namespace, pretty = NULL)

### replace_namespaced_csi_storage_capacity()

Replace the specified CSIStorageCapacity


    api$replace_namespaced_csi_storage_capacity(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_csi_storage_capacity()

Partially update the specified CSIStorageCapacity


    api$patch_namespaced_csi_storage_capacity(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_namespaced_csi_storage_capacity()

Delete a CSIStorageCapacity


    api$delete_namespaced_csi_storage_capacity(name, namespace,
      pretty = NULL, dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_storage_class()

List or watch objects of kind StorageClass


    api$list_storage_class(pretty = NULL, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### create_storage_class()

Create a StorageClass


    api$create_storage_class(body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### delete_collection_storage_class()

Delete collection of StorageClass


    api$delete_collection_storage_class(pretty = NULL, continue = NULL,
      dry_run = NULL, field_selector = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_storage_class()

Read the specified StorageClass


    api$read_storage_class(name, pretty = NULL)

### replace_storage_class()

Replace the specified StorageClass


    api$replace_storage_class(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### patch_storage_class()

Partially update the specified StorageClass


    api$patch_storage_class(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_storage_class()

Delete a StorageClass


    api$delete_storage_class(name, pretty = NULL, dry_run = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_volume_attachment()

List or watch objects of kind VolumeAttachment


    api$list_volume_attachment(pretty = NULL, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### create_volume_attachment()

Create a VolumeAttachment


    api$create_volume_attachment(body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### delete_collection_volume_attachment()

Delete collection of VolumeAttachment


    api$delete_collection_volume_attachment(pretty = NULL, continue = NULL,
      dry_run = NULL, field_selector = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_volume_attachment()

Read the specified VolumeAttachment


    api$read_volume_attachment(name, pretty = NULL)

### replace_volume_attachment()

Replace the specified VolumeAttachment


    api$replace_volume_attachment(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### patch_volume_attachment()

Partially update the specified VolumeAttachment


    api$patch_volume_attachment(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_volume_attachment()

Delete a VolumeAttachment


    api$delete_volume_attachment(name, pretty = NULL, dry_run = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_volume_attachment_status()

Read status of the specified VolumeAttachment


    api$read_volume_attachment_status(name, pretty = NULL)

### replace_volume_attachment_status()

Replace status of the specified VolumeAttachment


    api$replace_volume_attachment_status(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_volume_attachment_status()

Partially update status of the specified VolumeAttachment


    api$patch_volume_attachment_status(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### list_volume_attributes_class()

List or watch objects of kind VolumeAttributesClass. Added in Kubernetes
1.34.


    api$list_volume_attributes_class(pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_volume_attributes_class()

Create a VolumeAttributesClass. Added in Kubernetes 1.34.


    api$create_volume_attributes_class(body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### delete_collection_volume_attributes_class()

Delete collection of VolumeAttributesClass. Added in Kubernetes 1.34.


    api$delete_collection_volume_attributes_class(pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_volume_attributes_class()

Read the specified VolumeAttributesClass. Added in Kubernetes 1.34.


    api$read_volume_attributes_class(name, pretty = NULL)

### replace_volume_attributes_class()

Replace the specified VolumeAttributesClass. Added in Kubernetes 1.34.


    api$replace_volume_attributes_class(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_volume_attributes_class()

Partially update the specified VolumeAttributesClass. Added in
Kubernetes 1.34.


    api$patch_volume_attributes_class(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_volume_attributes_class()

Delete a VolumeAttributesClass. Added in Kubernetes 1.34.


    api$delete_volume_attributes_class(name, pretty = NULL, dry_run = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### watch_csi_driver_list()

Watch individual changes to a list of CSIDriver. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_csi_driver_list(allow_watch_bookmarks = NULL, continue = NULL,
      field_selector = NULL, label_selector = NULL, limit = NULL,
      pretty = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_csi_driver()

Watch changes to an object of kind CSIDriver. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter


    api$watch_csi_driver(name, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_csi_node_list()

Watch individual changes to a list of CSINode. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_csi_node_list(allow_watch_bookmarks = NULL, continue = NULL,
      field_selector = NULL, label_selector = NULL, limit = NULL,
      pretty = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_csi_node()

Watch changes to an object of kind CSINode. deprecated: use the 'watch'
parameter with a list operation instead, filtered to a single item with
the 'fieldSelector' parameter


    api$watch_csi_node(name, allow_watch_bookmarks = NULL, continue = NULL,
      field_selector = NULL, label_selector = NULL, limit = NULL,
      pretty = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_csi_storage_capacity_list_for_all_namespaces()

Watch individual changes to a list of CSIStorageCapacity. deprecated:
use the 'watch' parameter with a list operation instead


    api$watch_csi_storage_capacity_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_namespaced_csi_storage_capacity_list()

Watch individual changes to a list of CSIStorageCapacity. deprecated:
use the 'watch' parameter with a list operation instead


    api$watch_namespaced_csi_storage_capacity_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_csi_storage_capacity()

Watch changes to an object of kind CSIStorageCapacity. deprecated: use
the 'watch' parameter with a list operation instead, filtered to a
single item with the 'fieldSelector' parameter


    api$watch_namespaced_csi_storage_capacity(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_storage_class_list()

Watch individual changes to a list of StorageClass. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_storage_class_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_storage_class()

Watch changes to an object of kind StorageClass. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter


    api$watch_storage_class(name, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_volume_attachment_list()

Watch individual changes to a list of VolumeAttachment. deprecated: use
the 'watch' parameter with a list operation instead


    api$watch_volume_attachment_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_volume_attachment()

Watch changes to an object of kind VolumeAttachment. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter


    api$watch_volume_attachment(name, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_volume_attributes_class_list()

Watch individual changes to a list of VolumeAttributesClass. deprecated:
use the 'watch' parameter with a list operation instead. Added in
Kubernetes 1.34.


    api$watch_volume_attributes_class_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_volume_attributes_class()

Watch changes to an object of kind VolumeAttributesClass. deprecated:
use the 'watch' parameter with a list operation instead, filtered to a
single item with the 'fieldSelector' parameter. Added in Kubernetes
1.34.


    api$watch_volume_attributes_class(name, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)
