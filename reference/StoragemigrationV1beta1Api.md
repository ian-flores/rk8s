# StoragemigrationV1beta1Api

Typed client for the `StoragemigrationV1beta1` operations of the
Kubernetes API.

## Details

Added in Kubernetes 1.35; clusters on older releases don't serve it.

## Constructor


    api <- StoragemigrationV1beta1Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources. Added in Kubernetes 1.35.


    api$get_api_resources()

### list_storage_version_migration()

List or watch objects of kind StorageVersionMigration. Added in
Kubernetes 1.35.


    api$list_storage_version_migration(pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_storage_version_migration()

Create a StorageVersionMigration. Added in Kubernetes 1.35.


    api$create_storage_version_migration(body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_storage_version_migration()

Delete collection of StorageVersionMigration. Added in Kubernetes 1.35.


    api$delete_collection_storage_version_migration(pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_storage_version_migration()

Read the specified StorageVersionMigration. Added in Kubernetes 1.35.


    api$read_storage_version_migration(name, pretty = NULL)

### replace_storage_version_migration()

Replace the specified StorageVersionMigration. Added in Kubernetes 1.35.


    api$replace_storage_version_migration(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_storage_version_migration()

Partially update the specified StorageVersionMigration. Added in
Kubernetes 1.35.


    api$patch_storage_version_migration(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_storage_version_migration()

Delete a StorageVersionMigration. Added in Kubernetes 1.35.


    api$delete_storage_version_migration(name, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_storage_version_migration_status()

Read status of the specified StorageVersionMigration. Added in
Kubernetes 1.35.


    api$read_storage_version_migration_status(name, pretty = NULL)

### replace_storage_version_migration_status()

Replace status of the specified StorageVersionMigration. Added in
Kubernetes 1.35.


    api$replace_storage_version_migration_status(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_storage_version_migration_status()

Partially update status of the specified StorageVersionMigration. Added
in Kubernetes 1.35.


    api$patch_storage_version_migration_status(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### watch_storage_version_migration_list()

Watch individual changes to a list of StorageVersionMigration.
deprecated: use the 'watch' parameter with a list operation instead.
Added in Kubernetes 1.35.


    api$watch_storage_version_migration_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_storage_version_migration()

Watch changes to an object of kind StorageVersionMigration. deprecated:
use the 'watch' parameter with a list operation instead, filtered to a
single item with the 'fieldSelector' parameter. Added in Kubernetes
1.35.


    api$watch_storage_version_migration(name, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)
