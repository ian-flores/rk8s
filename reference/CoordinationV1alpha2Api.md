# CoordinationV1alpha2Api

Typed client for the `CoordinationV1alpha2` operations of the Kubernetes
API.

## Details

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    api <- CoordinationV1alpha2Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources. Added in Kubernetes 1.32.


    api$get_api_resources()

### list_lease_candidate_for_all_namespaces()

List or watch objects of kind LeaseCandidate. Added in Kubernetes 1.32.


    api$list_lease_candidate_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_namespaced_lease_candidate()

List or watch objects of kind LeaseCandidate. Added in Kubernetes 1.32.


    api$list_namespaced_lease_candidate(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_lease_candidate()

Create a LeaseCandidate. Added in Kubernetes 1.32.


    api$create_namespaced_lease_candidate(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_lease_candidate()

Delete collection of LeaseCandidate. Added in Kubernetes 1.32.


    api$delete_collection_namespaced_lease_candidate(namespace,
      pretty = NULL, continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_lease_candidate()

Read the specified LeaseCandidate. Added in Kubernetes 1.32.


    api$read_namespaced_lease_candidate(name, namespace, pretty = NULL)

### replace_namespaced_lease_candidate()

Replace the specified LeaseCandidate. Added in Kubernetes 1.32.


    api$replace_namespaced_lease_candidate(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_lease_candidate()

Partially update the specified LeaseCandidate. Added in Kubernetes 1.32.


    api$patch_namespaced_lease_candidate(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_namespaced_lease_candidate()

Delete a LeaseCandidate. Added in Kubernetes 1.32.


    api$delete_namespaced_lease_candidate(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### watch_lease_candidate_list_for_all_namespaces()

Watch individual changes to a list of LeaseCandidate. deprecated: use
the 'watch' parameter with a list operation instead. Added in Kubernetes
1.32.


    api$watch_lease_candidate_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_namespaced_lease_candidate_list()

Watch individual changes to a list of LeaseCandidate. deprecated: use
the 'watch' parameter with a list operation instead. Added in Kubernetes
1.32.


    api$watch_namespaced_lease_candidate_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_lease_candidate()

Watch changes to an object of kind LeaseCandidate. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter. Added in Kubernetes 1.32.


    api$watch_namespaced_lease_candidate(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)
