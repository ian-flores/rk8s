# AdmissionregistrationV1beta1Api

Typed client for the `AdmissionregistrationV1beta1` operations of the
Kubernetes API.

## Details

Added in Kubernetes 1.28; clusters on older releases don't serve it.

## Constructor


    api <- AdmissionregistrationV1beta1Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources. Added in Kubernetes 1.28.


    api$get_api_resources()

### list_mutating_admission_policy()

List or watch objects of kind MutatingAdmissionPolicy. Added in
Kubernetes 1.34.


    api$list_mutating_admission_policy(pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_mutating_admission_policy()

Create a MutatingAdmissionPolicy. Added in Kubernetes 1.34.


    api$create_mutating_admission_policy(body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_mutating_admission_policy()

Delete collection of MutatingAdmissionPolicy. Added in Kubernetes 1.34.


    api$delete_collection_mutating_admission_policy(pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_mutating_admission_policy()

Read the specified MutatingAdmissionPolicy. Added in Kubernetes 1.34.


    api$read_mutating_admission_policy(name, pretty = NULL)

### replace_mutating_admission_policy()

Replace the specified MutatingAdmissionPolicy. Added in Kubernetes 1.34.


    api$replace_mutating_admission_policy(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_mutating_admission_policy()

Partially update the specified MutatingAdmissionPolicy. Added in
Kubernetes 1.34.


    api$patch_mutating_admission_policy(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_mutating_admission_policy()

Delete a MutatingAdmissionPolicy. Added in Kubernetes 1.34.


    api$delete_mutating_admission_policy(name, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_mutating_admission_policy_binding()

List or watch objects of kind MutatingAdmissionPolicyBinding. Added in
Kubernetes 1.34.


    api$list_mutating_admission_policy_binding(pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_mutating_admission_policy_binding()

Create a MutatingAdmissionPolicyBinding. Added in Kubernetes 1.34.


    api$create_mutating_admission_policy_binding(body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_mutating_admission_policy_binding()

Delete collection of MutatingAdmissionPolicyBinding. Added in Kubernetes
1.34.


    api$delete_collection_mutating_admission_policy_binding(pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_mutating_admission_policy_binding()

Read the specified MutatingAdmissionPolicyBinding. Added in Kubernetes
1.34.


    api$read_mutating_admission_policy_binding(name, pretty = NULL)

### replace_mutating_admission_policy_binding()

Replace the specified MutatingAdmissionPolicyBinding. Added in
Kubernetes 1.34.


    api$replace_mutating_admission_policy_binding(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_mutating_admission_policy_binding()

Partially update the specified MutatingAdmissionPolicyBinding. Added in
Kubernetes 1.34.


    api$patch_mutating_admission_policy_binding(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_mutating_admission_policy_binding()

Delete a MutatingAdmissionPolicyBinding. Added in Kubernetes 1.34.


    api$delete_mutating_admission_policy_binding(name, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### watch_mutating_admission_policy_list()

Watch individual changes to a list of MutatingAdmissionPolicy.
deprecated: use the 'watch' parameter with a list operation instead.
Added in Kubernetes 1.34.


    api$watch_mutating_admission_policy_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_mutating_admission_policy()

Watch changes to an object of kind MutatingAdmissionPolicy. deprecated:
use the 'watch' parameter with a list operation instead, filtered to a
single item with the 'fieldSelector' parameter. Added in Kubernetes
1.34.


    api$watch_mutating_admission_policy(name, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_mutating_admission_policy_binding_list()

Watch individual changes to a list of MutatingAdmissionPolicyBinding.
deprecated: use the 'watch' parameter with a list operation instead.
Added in Kubernetes 1.34.


    api$watch_mutating_admission_policy_binding_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_mutating_admission_policy_binding()

Watch changes to an object of kind MutatingAdmissionPolicyBinding.
deprecated: use the 'watch' parameter with a list operation instead,
filtered to a single item with the 'fieldSelector' parameter. Added in
Kubernetes 1.34.


    api$watch_mutating_admission_policy_binding(name,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)
