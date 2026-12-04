# ApiextensionsV1Api

Typed client for the `ApiextensionsV1` operations of the Kubernetes API.

## Constructor


    api <- ApiextensionsV1Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources


    api$get_api_resources()

### list_custom_resource_definition()

List or watch objects of kind CustomResourceDefinition


    api$list_custom_resource_definition(pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_custom_resource_definition()

Create a CustomResourceDefinition


    api$create_custom_resource_definition(body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_custom_resource_definition()

Delete collection of CustomResourceDefinition


    api$delete_collection_custom_resource_definition(pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_custom_resource_definition()

Read the specified CustomResourceDefinition


    api$read_custom_resource_definition(name, pretty = NULL)

### replace_custom_resource_definition()

Replace the specified CustomResourceDefinition


    api$replace_custom_resource_definition(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_custom_resource_definition()

Partially update the specified CustomResourceDefinition


    api$patch_custom_resource_definition(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_custom_resource_definition()

Delete a CustomResourceDefinition


    api$delete_custom_resource_definition(name, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_custom_resource_definition_status()

Read status of the specified CustomResourceDefinition


    api$read_custom_resource_definition_status(name, pretty = NULL)

### replace_custom_resource_definition_status()

Replace status of the specified CustomResourceDefinition


    api$replace_custom_resource_definition_status(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_custom_resource_definition_status()

Partially update status of the specified CustomResourceDefinition


    api$patch_custom_resource_definition_status(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### watch_custom_resource_definition_list()

Watch individual changes to a list of CustomResourceDefinition.
deprecated: use the 'watch' parameter with a list operation instead


    api$watch_custom_resource_definition_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_custom_resource_definition()

Watch changes to an object of kind CustomResourceDefinition. deprecated:
use the 'watch' parameter with a list operation instead, filtered to a
single item with the 'fieldSelector' parameter


    api$watch_custom_resource_definition(name, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)
