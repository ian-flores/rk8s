# AdmissionregistrationV1Api

Typed client for the `AdmissionregistrationV1` operations of the
Kubernetes API.

## Constructor


    api <- AdmissionregistrationV1Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources


    api$get_api_resources()

### list_mutating_admission_policy()

List or watch objects of kind MutatingAdmissionPolicy. Added in
Kubernetes 1.36.


    api$list_mutating_admission_policy(pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_mutating_admission_policy()

Create a MutatingAdmissionPolicy. Added in Kubernetes 1.36.


    api$create_mutating_admission_policy(body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_mutating_admission_policy()

Delete collection of MutatingAdmissionPolicy. Added in Kubernetes 1.36.


    api$delete_collection_mutating_admission_policy(pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_mutating_admission_policy()

Read the specified MutatingAdmissionPolicy. Added in Kubernetes 1.36.


    api$read_mutating_admission_policy(name, pretty = NULL)

### replace_mutating_admission_policy()

Replace the specified MutatingAdmissionPolicy. Added in Kubernetes 1.36.


    api$replace_mutating_admission_policy(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_mutating_admission_policy()

Partially update the specified MutatingAdmissionPolicy. Added in
Kubernetes 1.36.


    api$patch_mutating_admission_policy(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_mutating_admission_policy()

Delete a MutatingAdmissionPolicy. Added in Kubernetes 1.36.


    api$delete_mutating_admission_policy(name, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_mutating_admission_policy_binding()

List or watch objects of kind MutatingAdmissionPolicyBinding. Added in
Kubernetes 1.36.


    api$list_mutating_admission_policy_binding(pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_mutating_admission_policy_binding()

Create a MutatingAdmissionPolicyBinding. Added in Kubernetes 1.36.


    api$create_mutating_admission_policy_binding(body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_mutating_admission_policy_binding()

Delete collection of MutatingAdmissionPolicyBinding. Added in Kubernetes
1.36.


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
1.36.


    api$read_mutating_admission_policy_binding(name, pretty = NULL)

### replace_mutating_admission_policy_binding()

Replace the specified MutatingAdmissionPolicyBinding. Added in
Kubernetes 1.36.


    api$replace_mutating_admission_policy_binding(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_mutating_admission_policy_binding()

Partially update the specified MutatingAdmissionPolicyBinding. Added in
Kubernetes 1.36.


    api$patch_mutating_admission_policy_binding(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_mutating_admission_policy_binding()

Delete a MutatingAdmissionPolicyBinding. Added in Kubernetes 1.36.


    api$delete_mutating_admission_policy_binding(name, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_mutating_webhook_configuration()

List or watch objects of kind MutatingWebhookConfiguration


    api$list_mutating_webhook_configuration(pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_mutating_webhook_configuration()

Create a MutatingWebhookConfiguration


    api$create_mutating_webhook_configuration(body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_mutating_webhook_configuration()

Delete collection of MutatingWebhookConfiguration


    api$delete_collection_mutating_webhook_configuration(pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_mutating_webhook_configuration()

Read the specified MutatingWebhookConfiguration


    api$read_mutating_webhook_configuration(name, pretty = NULL)

### replace_mutating_webhook_configuration()

Replace the specified MutatingWebhookConfiguration


    api$replace_mutating_webhook_configuration(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_mutating_webhook_configuration()

Partially update the specified MutatingWebhookConfiguration


    api$patch_mutating_webhook_configuration(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_mutating_webhook_configuration()

Delete a MutatingWebhookConfiguration


    api$delete_mutating_webhook_configuration(name, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_validating_admission_policy()

List or watch objects of kind ValidatingAdmissionPolicy. Added in
Kubernetes 1.30.


    api$list_validating_admission_policy(pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_validating_admission_policy()

Create a ValidatingAdmissionPolicy. Added in Kubernetes 1.30.


    api$create_validating_admission_policy(body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_validating_admission_policy()

Delete collection of ValidatingAdmissionPolicy. Added in Kubernetes
1.30.


    api$delete_collection_validating_admission_policy(pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_validating_admission_policy()

Read the specified ValidatingAdmissionPolicy. Added in Kubernetes 1.30.


    api$read_validating_admission_policy(name, pretty = NULL)

### replace_validating_admission_policy()

Replace the specified ValidatingAdmissionPolicy. Added in Kubernetes
1.30.


    api$replace_validating_admission_policy(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_validating_admission_policy()

Partially update the specified ValidatingAdmissionPolicy. Added in
Kubernetes 1.30.


    api$patch_validating_admission_policy(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_validating_admission_policy()

Delete a ValidatingAdmissionPolicy. Added in Kubernetes 1.30.


    api$delete_validating_admission_policy(name, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_validating_admission_policy_status()

Read status of the specified ValidatingAdmissionPolicy. Added in
Kubernetes 1.30.


    api$read_validating_admission_policy_status(name, pretty = NULL)

### replace_validating_admission_policy_status()

Replace status of the specified ValidatingAdmissionPolicy. Added in
Kubernetes 1.30.


    api$replace_validating_admission_policy_status(name, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_validating_admission_policy_status()

Partially update status of the specified ValidatingAdmissionPolicy.
Added in Kubernetes 1.30.


    api$patch_validating_admission_policy_status(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### list_validating_admission_policy_binding()

List or watch objects of kind ValidatingAdmissionPolicyBinding. Added in
Kubernetes 1.30.


    api$list_validating_admission_policy_binding(pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_validating_admission_policy_binding()

Create a ValidatingAdmissionPolicyBinding. Added in Kubernetes 1.30.


    api$create_validating_admission_policy_binding(body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_validating_admission_policy_binding()

Delete collection of ValidatingAdmissionPolicyBinding. Added in
Kubernetes 1.30.


    api$delete_collection_validating_admission_policy_binding(pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_validating_admission_policy_binding()

Read the specified ValidatingAdmissionPolicyBinding. Added in Kubernetes
1.30.


    api$read_validating_admission_policy_binding(name, pretty = NULL)

### replace_validating_admission_policy_binding()

Replace the specified ValidatingAdmissionPolicyBinding. Added in
Kubernetes 1.30.


    api$replace_validating_admission_policy_binding(name, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_validating_admission_policy_binding()

Partially update the specified ValidatingAdmissionPolicyBinding. Added
in Kubernetes 1.30.


    api$patch_validating_admission_policy_binding(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_validating_admission_policy_binding()

Delete a ValidatingAdmissionPolicyBinding. Added in Kubernetes 1.30.


    api$delete_validating_admission_policy_binding(name, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_validating_webhook_configuration()

List or watch objects of kind ValidatingWebhookConfiguration


    api$list_validating_webhook_configuration(pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_validating_webhook_configuration()

Create a ValidatingWebhookConfiguration


    api$create_validating_webhook_configuration(body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_validating_webhook_configuration()

Delete collection of ValidatingWebhookConfiguration


    api$delete_collection_validating_webhook_configuration(pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_validating_webhook_configuration()

Read the specified ValidatingWebhookConfiguration


    api$read_validating_webhook_configuration(name, pretty = NULL)

### replace_validating_webhook_configuration()

Replace the specified ValidatingWebhookConfiguration


    api$replace_validating_webhook_configuration(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_validating_webhook_configuration()

Partially update the specified ValidatingWebhookConfiguration


    api$patch_validating_webhook_configuration(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_validating_webhook_configuration()

Delete a ValidatingWebhookConfiguration


    api$delete_validating_webhook_configuration(name, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### watch_mutating_admission_policy_list()

Watch individual changes to a list of MutatingAdmissionPolicy.
deprecated: use the 'watch' parameter with a list operation instead.
Added in Kubernetes 1.36.


    api$watch_mutating_admission_policy_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_mutating_admission_policy()

Watch changes to an object of kind MutatingAdmissionPolicy. deprecated:
use the 'watch' parameter with a list operation instead, filtered to a
single item with the 'fieldSelector' parameter. Added in Kubernetes
1.36.


    api$watch_mutating_admission_policy(name, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_mutating_admission_policy_binding_list()

Watch individual changes to a list of MutatingAdmissionPolicyBinding.
deprecated: use the 'watch' parameter with a list operation instead.
Added in Kubernetes 1.36.


    api$watch_mutating_admission_policy_binding_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_mutating_admission_policy_binding()

Watch changes to an object of kind MutatingAdmissionPolicyBinding.
deprecated: use the 'watch' parameter with a list operation instead,
filtered to a single item with the 'fieldSelector' parameter. Added in
Kubernetes 1.36.


    api$watch_mutating_admission_policy_binding(name,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_mutating_webhook_configuration_list()

Watch individual changes to a list of MutatingWebhookConfiguration.
deprecated: use the 'watch' parameter with a list operation instead


    api$watch_mutating_webhook_configuration_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_mutating_webhook_configuration()

Watch changes to an object of kind MutatingWebhookConfiguration.
deprecated: use the 'watch' parameter with a list operation instead,
filtered to a single item with the 'fieldSelector' parameter


    api$watch_mutating_webhook_configuration(name,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_validating_admission_policy_list()

Watch individual changes to a list of ValidatingAdmissionPolicy.
deprecated: use the 'watch' parameter with a list operation instead.
Added in Kubernetes 1.30.


    api$watch_validating_admission_policy_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_validating_admission_policy()

Watch changes to an object of kind ValidatingAdmissionPolicy.
deprecated: use the 'watch' parameter with a list operation instead,
filtered to a single item with the 'fieldSelector' parameter. Added in
Kubernetes 1.30.


    api$watch_validating_admission_policy(name,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_validating_admission_policy_binding_list()

Watch individual changes to a list of ValidatingAdmissionPolicyBinding.
deprecated: use the 'watch' parameter with a list operation instead.
Added in Kubernetes 1.30.


    api$watch_validating_admission_policy_binding_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_validating_admission_policy_binding()

Watch changes to an object of kind ValidatingAdmissionPolicyBinding.
deprecated: use the 'watch' parameter with a list operation instead,
filtered to a single item with the 'fieldSelector' parameter. Added in
Kubernetes 1.30.


    api$watch_validating_admission_policy_binding(name,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_validating_webhook_configuration_list()

Watch individual changes to a list of ValidatingWebhookConfiguration.
deprecated: use the 'watch' parameter with a list operation instead


    api$watch_validating_webhook_configuration_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_validating_webhook_configuration()

Watch changes to an object of kind ValidatingWebhookConfiguration.
deprecated: use the 'watch' parameter with a list operation instead,
filtered to a single item with the 'fieldSelector' parameter


    api$watch_validating_webhook_configuration(name,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)
