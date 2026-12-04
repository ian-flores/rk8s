# BatchV1Api

Typed client for the `BatchV1` operations of the Kubernetes API.

## Constructor


    api <- BatchV1Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources


    api$get_api_resources()

### list_cron_job_for_all_namespaces()

List or watch objects of kind CronJob


    api$list_cron_job_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_job_for_all_namespaces()

List or watch objects of kind Job


    api$list_job_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_namespaced_cron_job()

List or watch objects of kind CronJob


    api$list_namespaced_cron_job(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_cron_job()

Create a CronJob


    api$create_namespaced_cron_job(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_cron_job()

Delete collection of CronJob


    api$delete_collection_namespaced_cron_job(namespace, pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_cron_job()

Read the specified CronJob


    api$read_namespaced_cron_job(name, namespace, pretty = NULL)

### replace_namespaced_cron_job()

Replace the specified CronJob


    api$replace_namespaced_cron_job(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_namespaced_cron_job()

Partially update the specified CronJob


    api$patch_namespaced_cron_job(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_namespaced_cron_job()

Delete a CronJob


    api$delete_namespaced_cron_job(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_namespaced_cron_job_status()

Read status of the specified CronJob


    api$read_namespaced_cron_job_status(name, namespace, pretty = NULL)

### replace_namespaced_cron_job_status()

Replace status of the specified CronJob


    api$replace_namespaced_cron_job_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_cron_job_status()

Partially update status of the specified CronJob


    api$patch_namespaced_cron_job_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### list_namespaced_job()

List or watch objects of kind Job


    api$list_namespaced_job(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_job()

Create a Job


    api$create_namespaced_job(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_job()

Delete collection of Job


    api$delete_collection_namespaced_job(namespace, pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_job()

Read the specified Job


    api$read_namespaced_job(name, namespace, pretty = NULL)

### replace_namespaced_job()

Replace the specified Job


    api$replace_namespaced_job(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_namespaced_job()

Partially update the specified Job


    api$patch_namespaced_job(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_namespaced_job()

Delete a Job


    api$delete_namespaced_job(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_namespaced_job_status()

Read status of the specified Job


    api$read_namespaced_job_status(name, namespace, pretty = NULL)

### replace_namespaced_job_status()

Replace status of the specified Job


    api$replace_namespaced_job_status(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_namespaced_job_status()

Partially update status of the specified Job


    api$patch_namespaced_job_status(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### watch_cron_job_list_for_all_namespaces()

Watch individual changes to a list of CronJob. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_cron_job_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_job_list_for_all_namespaces()

Watch individual changes to a list of Job. deprecated: use the 'watch'
parameter with a list operation instead


    api$watch_job_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_namespaced_cron_job_list()

Watch individual changes to a list of CronJob. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_namespaced_cron_job_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_cron_job()

Watch changes to an object of kind CronJob. deprecated: use the 'watch'
parameter with a list operation instead, filtered to a single item with
the 'fieldSelector' parameter


    api$watch_namespaced_cron_job(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_job_list()

Watch individual changes to a list of Job. deprecated: use the 'watch'
parameter with a list operation instead


    api$watch_namespaced_job_list(namespace, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_namespaced_job()

Watch changes to an object of kind Job. deprecated: use the 'watch'
parameter with a list operation instead, filtered to a single item with
the 'fieldSelector' parameter


    api$watch_namespaced_job(name, namespace, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)
