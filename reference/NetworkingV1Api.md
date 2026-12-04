# NetworkingV1Api

Typed client for the `NetworkingV1` operations of the Kubernetes API.

## Constructor


    api <- NetworkingV1Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources


    api$get_api_resources()

### list_ingress_class()

List or watch objects of kind IngressClass


    api$list_ingress_class(pretty = NULL, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### create_ingress_class()

Create an IngressClass


    api$create_ingress_class(body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### delete_collection_ingress_class()

Delete collection of IngressClass


    api$delete_collection_ingress_class(pretty = NULL, continue = NULL,
      dry_run = NULL, field_selector = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_ingress_class()

Read the specified IngressClass


    api$read_ingress_class(name, pretty = NULL)

### replace_ingress_class()

Replace the specified IngressClass


    api$replace_ingress_class(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### patch_ingress_class()

Partially update the specified IngressClass


    api$patch_ingress_class(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_ingress_class()

Delete an IngressClass


    api$delete_ingress_class(name, pretty = NULL, dry_run = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_ingress_for_all_namespaces()

List or watch objects of kind Ingress


    api$list_ingress_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_ip_address()

List or watch objects of kind IPAddress. Added in Kubernetes 1.33.


    api$list_ip_address(pretty = NULL, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### create_ip_address()

Create an IPAddress. Added in Kubernetes 1.33.


    api$create_ip_address(body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### delete_collection_ip_address()

Delete collection of IPAddress. Added in Kubernetes 1.33.


    api$delete_collection_ip_address(pretty = NULL, continue = NULL,
      dry_run = NULL, field_selector = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_ip_address()

Read the specified IPAddress. Added in Kubernetes 1.33.


    api$read_ip_address(name, pretty = NULL)

### replace_ip_address()

Replace the specified IPAddress. Added in Kubernetes 1.33.


    api$replace_ip_address(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### patch_ip_address()

Partially update the specified IPAddress. Added in Kubernetes 1.33.


    api$patch_ip_address(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_ip_address()

Delete an IPAddress. Added in Kubernetes 1.33.


    api$delete_ip_address(name, pretty = NULL, dry_run = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_namespaced_ingress()

List or watch objects of kind Ingress


    api$list_namespaced_ingress(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_ingress()

Create an Ingress


    api$create_namespaced_ingress(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_ingress()

Delete collection of Ingress


    api$delete_collection_namespaced_ingress(namespace, pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_ingress()

Read the specified Ingress


    api$read_namespaced_ingress(name, namespace, pretty = NULL)

### replace_namespaced_ingress()

Replace the specified Ingress


    api$replace_namespaced_ingress(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_namespaced_ingress()

Partially update the specified Ingress


    api$patch_namespaced_ingress(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_namespaced_ingress()

Delete an Ingress


    api$delete_namespaced_ingress(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_namespaced_ingress_status()

Read status of the specified Ingress


    api$read_namespaced_ingress_status(name, namespace, pretty = NULL)

### replace_namespaced_ingress_status()

Replace status of the specified Ingress


    api$replace_namespaced_ingress_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_ingress_status()

Partially update status of the specified Ingress


    api$patch_namespaced_ingress_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### list_namespaced_network_policy()

List or watch objects of kind NetworkPolicy


    api$list_namespaced_network_policy(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_network_policy()

Create a NetworkPolicy


    api$create_namespaced_network_policy(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_network_policy()

Delete collection of NetworkPolicy


    api$delete_collection_namespaced_network_policy(namespace,
      pretty = NULL, continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_network_policy()

Read the specified NetworkPolicy


    api$read_namespaced_network_policy(name, namespace, pretty = NULL)

### replace_namespaced_network_policy()

Replace the specified NetworkPolicy


    api$replace_namespaced_network_policy(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_network_policy()

Partially update the specified NetworkPolicy


    api$patch_namespaced_network_policy(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_namespaced_network_policy()

Delete a NetworkPolicy


    api$delete_namespaced_network_policy(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_network_policy_for_all_namespaces()

List or watch objects of kind NetworkPolicy


    api$list_network_policy_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_service_cidr()

List or watch objects of kind ServiceCIDR. Added in Kubernetes 1.33.


    api$list_service_cidr(pretty = NULL, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### create_service_cidr()

Create a ServiceCIDR. Added in Kubernetes 1.33.


    api$create_service_cidr(body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### delete_collection_service_cidr()

Delete collection of ServiceCIDR. Added in Kubernetes 1.33.


    api$delete_collection_service_cidr(pretty = NULL, continue = NULL,
      dry_run = NULL, field_selector = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_service_cidr()

Read the specified ServiceCIDR. Added in Kubernetes 1.33.


    api$read_service_cidr(name, pretty = NULL)

### replace_service_cidr()

Replace the specified ServiceCIDR. Added in Kubernetes 1.33.


    api$replace_service_cidr(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### patch_service_cidr()

Partially update the specified ServiceCIDR. Added in Kubernetes 1.33.


    api$patch_service_cidr(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_service_cidr()

Delete a ServiceCIDR. Added in Kubernetes 1.33.


    api$delete_service_cidr(name, pretty = NULL, dry_run = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_service_cidr_status()

Read status of the specified ServiceCIDR. Added in Kubernetes 1.33.


    api$read_service_cidr_status(name, pretty = NULL)

### replace_service_cidr_status()

Replace status of the specified ServiceCIDR. Added in Kubernetes 1.33.


    api$replace_service_cidr_status(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_service_cidr_status()

Partially update status of the specified ServiceCIDR. Added in
Kubernetes 1.33.


    api$patch_service_cidr_status(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### watch_ingress_class_list()

Watch individual changes to a list of IngressClass. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_ingress_class_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_ingress_class()

Watch changes to an object of kind IngressClass. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter


    api$watch_ingress_class(name, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_ingress_list_for_all_namespaces()

Watch individual changes to a list of Ingress. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_ingress_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_ip_address_list()

Watch individual changes to a list of IPAddress. deprecated: use the
'watch' parameter with a list operation instead. Added in Kubernetes
1.33.


    api$watch_ip_address_list(allow_watch_bookmarks = NULL, continue = NULL,
      field_selector = NULL, label_selector = NULL, limit = NULL,
      pretty = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_ip_address()

Watch changes to an object of kind IPAddress. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter. Added in Kubernetes 1.33.


    api$watch_ip_address(name, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_namespaced_ingress_list()

Watch individual changes to a list of Ingress. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_namespaced_ingress_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_ingress()

Watch changes to an object of kind Ingress. deprecated: use the 'watch'
parameter with a list operation instead, filtered to a single item with
the 'fieldSelector' parameter


    api$watch_namespaced_ingress(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_network_policy_list()

Watch individual changes to a list of NetworkPolicy. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_namespaced_network_policy_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_network_policy()

Watch changes to an object of kind NetworkPolicy. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter


    api$watch_namespaced_network_policy(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_network_policy_list_for_all_namespaces()

Watch individual changes to a list of NetworkPolicy. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_network_policy_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_service_cidr_list()

Watch individual changes to a list of ServiceCIDR. deprecated: use the
'watch' parameter with a list operation instead. Added in Kubernetes
1.33.


    api$watch_service_cidr_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_service_cidr()

Watch changes to an object of kind ServiceCIDR. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter. Added in Kubernetes 1.33.


    api$watch_service_cidr(name, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)
