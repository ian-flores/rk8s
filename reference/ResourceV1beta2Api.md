# ResourceV1beta2Api

Typed client for the `ResourceV1beta2` operations of the Kubernetes API.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    api <- ResourceV1beta2Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources. Added in Kubernetes 1.33.


    api$get_api_resources()

### list_device_class()

List or watch objects of kind DeviceClass. Added in Kubernetes 1.33.


    api$list_device_class(pretty = NULL, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### create_device_class()

Create a DeviceClass. Added in Kubernetes 1.33.


    api$create_device_class(body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### delete_collection_device_class()

Delete collection of DeviceClass. Added in Kubernetes 1.33.


    api$delete_collection_device_class(pretty = NULL, continue = NULL,
      dry_run = NULL, field_selector = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_device_class()

Read the specified DeviceClass. Added in Kubernetes 1.33.


    api$read_device_class(name, pretty = NULL)

### replace_device_class()

Replace the specified DeviceClass. Added in Kubernetes 1.33.


    api$replace_device_class(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### patch_device_class()

Partially update the specified DeviceClass. Added in Kubernetes 1.33.


    api$patch_device_class(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_device_class()

Delete a DeviceClass. Added in Kubernetes 1.33.


    api$delete_device_class(name, pretty = NULL, dry_run = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_device_taint_rule()

List or watch objects of kind DeviceTaintRule. Added in Kubernetes 1.36.


    api$list_device_taint_rule(pretty = NULL, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### create_device_taint_rule()

Create a DeviceTaintRule. Added in Kubernetes 1.36.


    api$create_device_taint_rule(body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### delete_collection_device_taint_rule()

Delete collection of DeviceTaintRule. Added in Kubernetes 1.36.


    api$delete_collection_device_taint_rule(pretty = NULL, continue = NULL,
      dry_run = NULL, field_selector = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_device_taint_rule()

Read the specified DeviceTaintRule. Added in Kubernetes 1.36.


    api$read_device_taint_rule(name, pretty = NULL)

### replace_device_taint_rule()

Replace the specified DeviceTaintRule. Added in Kubernetes 1.36.


    api$replace_device_taint_rule(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### patch_device_taint_rule()

Partially update the specified DeviceTaintRule. Added in Kubernetes
1.36.


    api$patch_device_taint_rule(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_device_taint_rule()

Delete a DeviceTaintRule. Added in Kubernetes 1.36.


    api$delete_device_taint_rule(name, pretty = NULL, dry_run = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_device_taint_rule_status()

Read status of the specified DeviceTaintRule. Added in Kubernetes 1.36.


    api$read_device_taint_rule_status(name, pretty = NULL)

### replace_device_taint_rule_status()

Replace status of the specified DeviceTaintRule. Added in Kubernetes
1.36.


    api$replace_device_taint_rule_status(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_device_taint_rule_status()

Partially update status of the specified DeviceTaintRule. Added in
Kubernetes 1.36.


    api$patch_device_taint_rule_status(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### list_namespaced_resource_claim()

List or watch objects of kind ResourceClaim. Added in Kubernetes 1.33.


    api$list_namespaced_resource_claim(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_resource_claim()

Create a ResourceClaim. Added in Kubernetes 1.33.


    api$create_namespaced_resource_claim(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_resource_claim()

Delete collection of ResourceClaim. Added in Kubernetes 1.33.


    api$delete_collection_namespaced_resource_claim(namespace,
      pretty = NULL, continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_resource_claim()

Read the specified ResourceClaim. Added in Kubernetes 1.33.


    api$read_namespaced_resource_claim(name, namespace, pretty = NULL)

### replace_namespaced_resource_claim()

Replace the specified ResourceClaim. Added in Kubernetes 1.33.


    api$replace_namespaced_resource_claim(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_resource_claim()

Partially update the specified ResourceClaim. Added in Kubernetes 1.33.


    api$patch_namespaced_resource_claim(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_namespaced_resource_claim()

Delete a ResourceClaim. Added in Kubernetes 1.33.


    api$delete_namespaced_resource_claim(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_namespaced_resource_claim_status()

Read status of the specified ResourceClaim. Added in Kubernetes 1.33.


    api$read_namespaced_resource_claim_status(name, namespace,
      pretty = NULL)

### replace_namespaced_resource_claim_status()

Replace status of the specified ResourceClaim. Added in Kubernetes 1.33.


    api$replace_namespaced_resource_claim_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_resource_claim_status()

Partially update status of the specified ResourceClaim. Added in
Kubernetes 1.33.


    api$patch_namespaced_resource_claim_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### list_namespaced_resource_claim_template()

List or watch objects of kind ResourceClaimTemplate. Added in Kubernetes
1.33.


    api$list_namespaced_resource_claim_template(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_resource_claim_template()

Create a ResourceClaimTemplate. Added in Kubernetes 1.33.


    api$create_namespaced_resource_claim_template(namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### delete_collection_namespaced_resource_claim_template()

Delete collection of ResourceClaimTemplate. Added in Kubernetes 1.33.


    api$delete_collection_namespaced_resource_claim_template(namespace,
      pretty = NULL, continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_resource_claim_template()

Read the specified ResourceClaimTemplate. Added in Kubernetes 1.33.


    api$read_namespaced_resource_claim_template(name, namespace,
      pretty = NULL)

### replace_namespaced_resource_claim_template()

Replace the specified ResourceClaimTemplate. Added in Kubernetes 1.33.


    api$replace_namespaced_resource_claim_template(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_resource_claim_template()

Partially update the specified ResourceClaimTemplate. Added in
Kubernetes 1.33.


    api$patch_namespaced_resource_claim_template(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_namespaced_resource_claim_template()

Delete a ResourceClaimTemplate. Added in Kubernetes 1.33.


    api$delete_namespaced_resource_claim_template(name, namespace,
      pretty = NULL, dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_resource_claim_for_all_namespaces()

List or watch objects of kind ResourceClaim. Added in Kubernetes 1.33.


    api$list_resource_claim_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_resource_claim_template_for_all_namespaces()

List or watch objects of kind ResourceClaimTemplate. Added in Kubernetes
1.33.


    api$list_resource_claim_template_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_resource_slice()

List or watch objects of kind ResourceSlice. Added in Kubernetes 1.33.


    api$list_resource_slice(pretty = NULL, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### create_resource_slice()

Create a ResourceSlice. Added in Kubernetes 1.33.


    api$create_resource_slice(body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### delete_collection_resource_slice()

Delete collection of ResourceSlice. Added in Kubernetes 1.33.


    api$delete_collection_resource_slice(pretty = NULL, continue = NULL,
      dry_run = NULL, field_selector = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_resource_slice()

Read the specified ResourceSlice. Added in Kubernetes 1.33.


    api$read_resource_slice(name, pretty = NULL)

### replace_resource_slice()

Replace the specified ResourceSlice. Added in Kubernetes 1.33.


    api$replace_resource_slice(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### patch_resource_slice()

Partially update the specified ResourceSlice. Added in Kubernetes 1.33.


    api$patch_resource_slice(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_resource_slice()

Delete a ResourceSlice. Added in Kubernetes 1.33.


    api$delete_resource_slice(name, pretty = NULL, dry_run = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### watch_device_class_list()

Watch individual changes to a list of DeviceClass. deprecated: use the
'watch' parameter with a list operation instead. Added in Kubernetes
1.33.


    api$watch_device_class_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_device_class()

Watch changes to an object of kind DeviceClass. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter. Added in Kubernetes 1.33.


    api$watch_device_class(name, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_device_taint_rule_list()

Watch individual changes to a list of DeviceTaintRule. deprecated: use
the 'watch' parameter with a list operation instead. Added in Kubernetes
1.36.


    api$watch_device_taint_rule_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_device_taint_rule()

Watch changes to an object of kind DeviceTaintRule. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter. Added in Kubernetes 1.36.


    api$watch_device_taint_rule(name, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_namespaced_resource_claim_list()

Watch individual changes to a list of ResourceClaim. deprecated: use the
'watch' parameter with a list operation instead. Added in Kubernetes
1.33.


    api$watch_namespaced_resource_claim_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_resource_claim()

Watch changes to an object of kind ResourceClaim. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter. Added in Kubernetes 1.33.


    api$watch_namespaced_resource_claim(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_resource_claim_template_list()

Watch individual changes to a list of ResourceClaimTemplate. deprecated:
use the 'watch' parameter with a list operation instead. Added in
Kubernetes 1.33.


    api$watch_namespaced_resource_claim_template_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_resource_claim_template()

Watch changes to an object of kind ResourceClaimTemplate. deprecated:
use the 'watch' parameter with a list operation instead, filtered to a
single item with the 'fieldSelector' parameter. Added in Kubernetes
1.33.


    api$watch_namespaced_resource_claim_template(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_resource_claim_list_for_all_namespaces()

Watch individual changes to a list of ResourceClaim. deprecated: use the
'watch' parameter with a list operation instead. Added in Kubernetes
1.33.


    api$watch_resource_claim_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_resource_claim_template_list_for_all_namespaces()

Watch individual changes to a list of ResourceClaimTemplate. deprecated:
use the 'watch' parameter with a list operation instead. Added in
Kubernetes 1.33.


    api$watch_resource_claim_template_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_resource_slice_list()

Watch individual changes to a list of ResourceSlice. deprecated: use the
'watch' parameter with a list operation instead. Added in Kubernetes
1.33.


    api$watch_resource_slice_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_resource_slice()

Watch changes to an object of kind ResourceSlice. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter. Added in Kubernetes 1.33.


    api$watch_resource_slice(name, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)
