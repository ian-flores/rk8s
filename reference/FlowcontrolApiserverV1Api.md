# FlowcontrolApiserverV1Api

Typed client for the `FlowcontrolApiserverV1` operations of the
Kubernetes API.

## Details

Added in Kubernetes 1.29; clusters on older releases don't serve it.

## Constructor


    api <- FlowcontrolApiserverV1Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources. Added in Kubernetes 1.29.


    api$get_api_resources()

### list_flow_schema()

List or watch objects of kind FlowSchema. Added in Kubernetes 1.29.


    api$list_flow_schema(pretty = NULL, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### create_flow_schema()

Create a FlowSchema. Added in Kubernetes 1.29.


    api$create_flow_schema(body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### delete_collection_flow_schema()

Delete collection of FlowSchema. Added in Kubernetes 1.29.


    api$delete_collection_flow_schema(pretty = NULL, continue = NULL,
      dry_run = NULL, field_selector = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_flow_schema()

Read the specified FlowSchema. Added in Kubernetes 1.29.


    api$read_flow_schema(name, pretty = NULL)

### replace_flow_schema()

Replace the specified FlowSchema. Added in Kubernetes 1.29.


    api$replace_flow_schema(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### patch_flow_schema()

Partially update the specified FlowSchema. Added in Kubernetes 1.29.


    api$patch_flow_schema(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_flow_schema()

Delete a FlowSchema. Added in Kubernetes 1.29.


    api$delete_flow_schema(name, pretty = NULL, dry_run = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_flow_schema_status()

Read status of the specified FlowSchema. Added in Kubernetes 1.29.


    api$read_flow_schema_status(name, pretty = NULL)

### replace_flow_schema_status()

Replace status of the specified FlowSchema. Added in Kubernetes 1.29.


    api$replace_flow_schema_status(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_flow_schema_status()

Partially update status of the specified FlowSchema. Added in Kubernetes
1.29.


    api$patch_flow_schema_status(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### list_priority_level_configuration()

List or watch objects of kind PriorityLevelConfiguration. Added in
Kubernetes 1.29.


    api$list_priority_level_configuration(pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_priority_level_configuration()

Create a PriorityLevelConfiguration. Added in Kubernetes 1.29.


    api$create_priority_level_configuration(body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_priority_level_configuration()

Delete collection of PriorityLevelConfiguration. Added in Kubernetes
1.29.


    api$delete_collection_priority_level_configuration(pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_priority_level_configuration()

Read the specified PriorityLevelConfiguration. Added in Kubernetes 1.29.


    api$read_priority_level_configuration(name, pretty = NULL)

### replace_priority_level_configuration()

Replace the specified PriorityLevelConfiguration. Added in Kubernetes
1.29.


    api$replace_priority_level_configuration(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_priority_level_configuration()

Partially update the specified PriorityLevelConfiguration. Added in
Kubernetes 1.29.


    api$patch_priority_level_configuration(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_priority_level_configuration()

Delete a PriorityLevelConfiguration. Added in Kubernetes 1.29.


    api$delete_priority_level_configuration(name, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_priority_level_configuration_status()

Read status of the specified PriorityLevelConfiguration. Added in
Kubernetes 1.29.


    api$read_priority_level_configuration_status(name, pretty = NULL)

### replace_priority_level_configuration_status()

Replace status of the specified PriorityLevelConfiguration. Added in
Kubernetes 1.29.


    api$replace_priority_level_configuration_status(name, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_priority_level_configuration_status()

Partially update status of the specified PriorityLevelConfiguration.
Added in Kubernetes 1.29.


    api$patch_priority_level_configuration_status(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### watch_flow_schema_list()

Watch individual changes to a list of FlowSchema. deprecated: use the
'watch' parameter with a list operation instead. Added in Kubernetes
1.29.


    api$watch_flow_schema_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_flow_schema()

Watch changes to an object of kind FlowSchema. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter. Added in Kubernetes 1.29.


    api$watch_flow_schema(name, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_priority_level_configuration_list()

Watch individual changes to a list of PriorityLevelConfiguration.
deprecated: use the 'watch' parameter with a list operation instead.
Added in Kubernetes 1.29.


    api$watch_priority_level_configuration_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_priority_level_configuration()

Watch changes to an object of kind PriorityLevelConfiguration.
deprecated: use the 'watch' parameter with a list operation instead,
filtered to a single item with the 'fieldSelector' parameter. Added in
Kubernetes 1.29.


    api$watch_priority_level_configuration(name,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)
