# CoreV1Api

Typed client for the `CoreV1` operations of the Kubernetes API.

## Constructor


    api <- CoreV1Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources


    api$get_api_resources()

### list_component_status()

List objects of kind ComponentStatus


    api$list_component_status(allow_watch_bookmarks = NULL, continue = NULL,
      field_selector = NULL, label_selector = NULL, limit = NULL,
      pretty = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### read_component_status()

Read the specified ComponentStatus


    api$read_component_status(name, pretty = NULL)

### list_config_map_for_all_namespaces()

List or watch objects of kind ConfigMap


    api$list_config_map_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_endpoints_for_all_namespaces()

List or watch objects of kind Endpoints


    api$list_endpoints_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_event_for_all_namespaces()

List or watch objects of kind Event


    api$list_event_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_limit_range_for_all_namespaces()

List or watch objects of kind LimitRange


    api$list_limit_range_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_namespace()

List or watch objects of kind Namespace


    api$list_namespace(pretty = NULL, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### create_namespace()

Create a Namespace


    api$create_namespace(body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### create_namespaced_binding()

Create a Binding


    api$create_namespaced_binding(namespace, body, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, pretty = NULL)

### list_namespaced_config_map()

List or watch objects of kind ConfigMap


    api$list_namespaced_config_map(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_config_map()

Create a ConfigMap


    api$create_namespaced_config_map(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_config_map()

Delete collection of ConfigMap


    api$delete_collection_namespaced_config_map(namespace, pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_config_map()

Read the specified ConfigMap


    api$read_namespaced_config_map(name, namespace, pretty = NULL)

### replace_namespaced_config_map()

Replace the specified ConfigMap


    api$replace_namespaced_config_map(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_namespaced_config_map()

Partially update the specified ConfigMap


    api$patch_namespaced_config_map(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_namespaced_config_map()

Delete a ConfigMap


    api$delete_namespaced_config_map(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_namespaced_endpoints()

List or watch objects of kind Endpoints


    api$list_namespaced_endpoints(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_endpoints()

Create Endpoints


    api$create_namespaced_endpoints(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_endpoints()

Delete collection of Endpoints


    api$delete_collection_namespaced_endpoints(namespace, pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_endpoints()

Read the specified Endpoints


    api$read_namespaced_endpoints(name, namespace, pretty = NULL)

### replace_namespaced_endpoints()

Replace the specified Endpoints


    api$replace_namespaced_endpoints(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_namespaced_endpoints()

Partially update the specified Endpoints


    api$patch_namespaced_endpoints(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_namespaced_endpoints()

Delete Endpoints


    api$delete_namespaced_endpoints(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_namespaced_event()

List or watch objects of kind Event


    api$list_namespaced_event(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_event()

Create an Event


    api$create_namespaced_event(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_event()

Delete collection of Event


    api$delete_collection_namespaced_event(namespace, pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_event()

Read the specified Event


    api$read_namespaced_event(name, namespace, pretty = NULL)

### replace_namespaced_event()

Replace the specified Event


    api$replace_namespaced_event(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_namespaced_event()

Partially update the specified Event


    api$patch_namespaced_event(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_namespaced_event()

Delete an Event


    api$delete_namespaced_event(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_namespaced_limit_range()

List or watch objects of kind LimitRange


    api$list_namespaced_limit_range(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_limit_range()

Create a LimitRange


    api$create_namespaced_limit_range(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_limit_range()

Delete collection of LimitRange


    api$delete_collection_namespaced_limit_range(namespace, pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_limit_range()

Read the specified LimitRange


    api$read_namespaced_limit_range(name, namespace, pretty = NULL)

### replace_namespaced_limit_range()

Replace the specified LimitRange


    api$replace_namespaced_limit_range(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_namespaced_limit_range()

Partially update the specified LimitRange


    api$patch_namespaced_limit_range(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_namespaced_limit_range()

Delete a LimitRange


    api$delete_namespaced_limit_range(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_namespaced_persistent_volume_claim()

List or watch objects of kind PersistentVolumeClaim


    api$list_namespaced_persistent_volume_claim(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_persistent_volume_claim()

Create a PersistentVolumeClaim


    api$create_namespaced_persistent_volume_claim(namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### delete_collection_namespaced_persistent_volume_claim()

Delete collection of PersistentVolumeClaim


    api$delete_collection_namespaced_persistent_volume_claim(namespace,
      pretty = NULL, continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_persistent_volume_claim()

Read the specified PersistentVolumeClaim


    api$read_namespaced_persistent_volume_claim(name, namespace,
      pretty = NULL)

### replace_namespaced_persistent_volume_claim()

Replace the specified PersistentVolumeClaim


    api$replace_namespaced_persistent_volume_claim(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_persistent_volume_claim()

Partially update the specified PersistentVolumeClaim


    api$patch_namespaced_persistent_volume_claim(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_namespaced_persistent_volume_claim()

Delete a PersistentVolumeClaim


    api$delete_namespaced_persistent_volume_claim(name, namespace,
      pretty = NULL, dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_namespaced_persistent_volume_claim_status()

Read status of the specified PersistentVolumeClaim


    api$read_namespaced_persistent_volume_claim_status(name, namespace,
      pretty = NULL)

### replace_namespaced_persistent_volume_claim_status()

Replace status of the specified PersistentVolumeClaim


    api$replace_namespaced_persistent_volume_claim_status(name, namespace,
      body, pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_persistent_volume_claim_status()

Partially update status of the specified PersistentVolumeClaim


    api$patch_namespaced_persistent_volume_claim_status(name, namespace,
      body, pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### list_namespaced_pod()

List or watch objects of kind Pod


    api$list_namespaced_pod(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_pod()

Create a Pod


    api$create_namespaced_pod(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_pod()

Delete collection of Pod


    api$delete_collection_namespaced_pod(namespace, pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_pod()

Read the specified Pod


    api$read_namespaced_pod(name, namespace, pretty = NULL)

### replace_namespaced_pod()

Replace the specified Pod


    api$replace_namespaced_pod(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_namespaced_pod()

Partially update the specified Pod


    api$patch_namespaced_pod(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_namespaced_pod()

Delete a Pod


    api$delete_namespaced_pod(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### connect_get_namespaced_pod_attach()

Connect GET requests to attach of Pod


    api$connect_get_namespaced_pod_attach(name, namespace, container = NULL,
      stderr = NULL, stdin = NULL, stdout = NULL, tty = NULL)

### connect_post_namespaced_pod_attach()

Connect POST requests to attach of Pod


    api$connect_post_namespaced_pod_attach(name, namespace,
      container = NULL, stderr = NULL, stdin = NULL, stdout = NULL,
      tty = NULL)

### create_namespaced_pod_binding()

Create binding of a Pod


    api$create_namespaced_pod_binding(name, namespace, body, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, pretty = NULL)

### read_namespaced_pod_ephemeralcontainers()

Read ephemeralcontainers of the specified Pod


    api$read_namespaced_pod_ephemeralcontainers(name, namespace,
      pretty = NULL)

### replace_namespaced_pod_ephemeralcontainers()

Replace ephemeralcontainers of the specified Pod


    api$replace_namespaced_pod_ephemeralcontainers(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_pod_ephemeralcontainers()

Partially update ephemeralcontainers of the specified Pod


    api$patch_namespaced_pod_ephemeralcontainers(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### create_namespaced_pod_eviction()

Create eviction of a Pod


    api$create_namespaced_pod_eviction(name, namespace, body,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      pretty = NULL)

### connect_get_namespaced_pod_exec()

Connect GET requests to exec of Pod


    api$connect_get_namespaced_pod_exec(name, namespace, command = NULL,
      container = NULL, stderr = NULL, stdin = NULL, stdout = NULL,
      tty = NULL)

### connect_post_namespaced_pod_exec()

Connect POST requests to exec of Pod


    api$connect_post_namespaced_pod_exec(name, namespace, command = NULL,
      container = NULL, stderr = NULL, stdin = NULL, stdout = NULL,
      tty = NULL)

### read_namespaced_pod_log()

Read log of the specified Pod


    api$read_namespaced_pod_log(name, namespace, container = NULL,
      follow = NULL, insecure_skip_tls_verify_backend = NULL,
      limit_bytes = NULL, pretty = NULL, previous = NULL,
      since_seconds = NULL, stream = NULL, tail_lines = NULL,
      timestamps = NULL)

### connect_get_namespaced_pod_portforward()

Connect GET requests to portforward of Pod


    api$connect_get_namespaced_pod_portforward(name, namespace,
      ports = NULL)

### connect_post_namespaced_pod_portforward()

Connect POST requests to portforward of Pod


    api$connect_post_namespaced_pod_portforward(name, namespace,
      ports = NULL)

### connect_get_namespaced_pod_proxy()

Connect GET requests to proxy of Pod


    api$connect_get_namespaced_pod_proxy(name, namespace, path = NULL)

### connect_post_namespaced_pod_proxy()

Connect POST requests to proxy of Pod


    api$connect_post_namespaced_pod_proxy(name, namespace, path = NULL)

### connect_put_namespaced_pod_proxy()

Connect PUT requests to proxy of Pod


    api$connect_put_namespaced_pod_proxy(name, namespace, path = NULL)

### connect_patch_namespaced_pod_proxy()

Connect PATCH requests to proxy of Pod


    api$connect_patch_namespaced_pod_proxy(name, namespace, path = NULL,
      content_type = "*/*")

### connect_delete_namespaced_pod_proxy()

Connect DELETE requests to proxy of Pod


    api$connect_delete_namespaced_pod_proxy(name, namespace, path = NULL)

### connect_options_namespaced_pod_proxy()

Connect OPTIONS requests to proxy of Pod


    api$connect_options_namespaced_pod_proxy(name, namespace, path = NULL)

### connect_head_namespaced_pod_proxy()

Connect HEAD requests to proxy of Pod


    api$connect_head_namespaced_pod_proxy(name, namespace, path = NULL)

### connect_get_namespaced_pod_proxy_with_path()

Connect GET requests to proxy of Pod


    api$connect_get_namespaced_pod_proxy_with_path(name, namespace, path,
      path_query = NULL)

### connect_post_namespaced_pod_proxy_with_path()

Connect POST requests to proxy of Pod


    api$connect_post_namespaced_pod_proxy_with_path(name, namespace, path,
      path_query = NULL)

### connect_put_namespaced_pod_proxy_with_path()

Connect PUT requests to proxy of Pod


    api$connect_put_namespaced_pod_proxy_with_path(name, namespace, path,
      path_query = NULL)

### connect_patch_namespaced_pod_proxy_with_path()

Connect PATCH requests to proxy of Pod


    api$connect_patch_namespaced_pod_proxy_with_path(name, namespace, path,
      path_query = NULL, content_type = "*/*")

### connect_delete_namespaced_pod_proxy_with_path()

Connect DELETE requests to proxy of Pod


    api$connect_delete_namespaced_pod_proxy_with_path(name, namespace, path,
      path_query = NULL)

### connect_options_namespaced_pod_proxy_with_path()

Connect OPTIONS requests to proxy of Pod


    api$connect_options_namespaced_pod_proxy_with_path(name, namespace,
      path, path_query = NULL)

### connect_head_namespaced_pod_proxy_with_path()

Connect HEAD requests to proxy of Pod


    api$connect_head_namespaced_pod_proxy_with_path(name, namespace, path,
      path_query = NULL)

### read_namespaced_pod_resize()

Read resize of the specified Pod. Added in Kubernetes 1.32.


    api$read_namespaced_pod_resize(name, namespace, pretty = NULL)

### replace_namespaced_pod_resize()

Replace resize of the specified Pod. Added in Kubernetes 1.32.


    api$replace_namespaced_pod_resize(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_namespaced_pod_resize()

Partially update resize of the specified Pod. Added in Kubernetes 1.32.


    api$patch_namespaced_pod_resize(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### read_namespaced_pod_status()

Read status of the specified Pod


    api$read_namespaced_pod_status(name, namespace, pretty = NULL)

### replace_namespaced_pod_status()

Replace status of the specified Pod


    api$replace_namespaced_pod_status(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_namespaced_pod_status()

Partially update status of the specified Pod


    api$patch_namespaced_pod_status(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### list_namespaced_pod_template()

List or watch objects of kind PodTemplate


    api$list_namespaced_pod_template(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_pod_template()

Create a PodTemplate


    api$create_namespaced_pod_template(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_pod_template()

Delete collection of PodTemplate


    api$delete_collection_namespaced_pod_template(namespace, pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_pod_template()

Read the specified PodTemplate


    api$read_namespaced_pod_template(name, namespace, pretty = NULL)

### replace_namespaced_pod_template()

Replace the specified PodTemplate


    api$replace_namespaced_pod_template(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_pod_template()

Partially update the specified PodTemplate


    api$patch_namespaced_pod_template(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_namespaced_pod_template()

Delete a PodTemplate


    api$delete_namespaced_pod_template(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_namespaced_replication_controller()

List or watch objects of kind ReplicationController


    api$list_namespaced_replication_controller(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_replication_controller()

Create a ReplicationController


    api$create_namespaced_replication_controller(namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### delete_collection_namespaced_replication_controller()

Delete collection of ReplicationController


    api$delete_collection_namespaced_replication_controller(namespace,
      pretty = NULL, continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_replication_controller()

Read the specified ReplicationController


    api$read_namespaced_replication_controller(name, namespace,
      pretty = NULL)

### replace_namespaced_replication_controller()

Replace the specified ReplicationController


    api$replace_namespaced_replication_controller(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_replication_controller()

Partially update the specified ReplicationController


    api$patch_namespaced_replication_controller(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_namespaced_replication_controller()

Delete a ReplicationController


    api$delete_namespaced_replication_controller(name, namespace,
      pretty = NULL, dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_namespaced_replication_controller_scale()

Read scale of the specified ReplicationController


    api$read_namespaced_replication_controller_scale(name, namespace,
      pretty = NULL)

### replace_namespaced_replication_controller_scale()

Replace scale of the specified ReplicationController


    api$replace_namespaced_replication_controller_scale(name, namespace,
      body, pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_replication_controller_scale()

Partially update scale of the specified ReplicationController


    api$patch_namespaced_replication_controller_scale(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### read_namespaced_replication_controller_status()

Read status of the specified ReplicationController


    api$read_namespaced_replication_controller_status(name, namespace,
      pretty = NULL)

### replace_namespaced_replication_controller_status()

Replace status of the specified ReplicationController


    api$replace_namespaced_replication_controller_status(name, namespace,
      body, pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_replication_controller_status()

Partially update status of the specified ReplicationController


    api$patch_namespaced_replication_controller_status(name, namespace,
      body, pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### list_namespaced_resource_quota()

List or watch objects of kind ResourceQuota


    api$list_namespaced_resource_quota(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_resource_quota()

Create a ResourceQuota


    api$create_namespaced_resource_quota(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_resource_quota()

Delete collection of ResourceQuota


    api$delete_collection_namespaced_resource_quota(namespace,
      pretty = NULL, continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_resource_quota()

Read the specified ResourceQuota


    api$read_namespaced_resource_quota(name, namespace, pretty = NULL)

### replace_namespaced_resource_quota()

Replace the specified ResourceQuota


    api$replace_namespaced_resource_quota(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_resource_quota()

Partially update the specified ResourceQuota


    api$patch_namespaced_resource_quota(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_namespaced_resource_quota()

Delete a ResourceQuota


    api$delete_namespaced_resource_quota(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_namespaced_resource_quota_status()

Read status of the specified ResourceQuota


    api$read_namespaced_resource_quota_status(name, namespace,
      pretty = NULL)

### replace_namespaced_resource_quota_status()

Replace status of the specified ResourceQuota


    api$replace_namespaced_resource_quota_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_resource_quota_status()

Partially update status of the specified ResourceQuota


    api$patch_namespaced_resource_quota_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### list_namespaced_secret()

List or watch objects of kind Secret


    api$list_namespaced_secret(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_secret()

Create a Secret


    api$create_namespaced_secret(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_secret()

Delete collection of Secret


    api$delete_collection_namespaced_secret(namespace, pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_secret()

Read the specified Secret


    api$read_namespaced_secret(name, namespace, pretty = NULL)

### replace_namespaced_secret()

Replace the specified Secret


    api$replace_namespaced_secret(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_namespaced_secret()

Partially update the specified Secret


    api$patch_namespaced_secret(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_namespaced_secret()

Delete a Secret


    api$delete_namespaced_secret(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_namespaced_service_account()

List or watch objects of kind ServiceAccount


    api$list_namespaced_service_account(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_service_account()

Create a ServiceAccount


    api$create_namespaced_service_account(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_service_account()

Delete collection of ServiceAccount


    api$delete_collection_namespaced_service_account(namespace,
      pretty = NULL, continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_service_account()

Read the specified ServiceAccount


    api$read_namespaced_service_account(name, namespace, pretty = NULL)

### replace_namespaced_service_account()

Replace the specified ServiceAccount


    api$replace_namespaced_service_account(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_service_account()

Partially update the specified ServiceAccount


    api$patch_namespaced_service_account(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_namespaced_service_account()

Delete a ServiceAccount


    api$delete_namespaced_service_account(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### create_namespaced_service_account_token()

Create token of a ServiceAccount


    api$create_namespaced_service_account_token(name, namespace, body,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      pretty = NULL)

### list_namespaced_service()

List or watch objects of kind Service


    api$list_namespaced_service(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_service()

Create a Service


    api$create_namespaced_service(namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_namespaced_service()

Delete collection of Service


    api$delete_collection_namespaced_service(namespace, pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_service()

Read the specified Service


    api$read_namespaced_service(name, namespace, pretty = NULL)

### replace_namespaced_service()

Replace the specified Service


    api$replace_namespaced_service(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_namespaced_service()

Partially update the specified Service


    api$patch_namespaced_service(name, namespace, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_namespaced_service()

Delete a Service


    api$delete_namespaced_service(name, namespace, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### connect_get_namespaced_service_proxy()

Connect GET requests to proxy of Service


    api$connect_get_namespaced_service_proxy(name, namespace, path = NULL)

### connect_post_namespaced_service_proxy()

Connect POST requests to proxy of Service


    api$connect_post_namespaced_service_proxy(name, namespace, path = NULL)

### connect_put_namespaced_service_proxy()

Connect PUT requests to proxy of Service


    api$connect_put_namespaced_service_proxy(name, namespace, path = NULL)

### connect_patch_namespaced_service_proxy()

Connect PATCH requests to proxy of Service


    api$connect_patch_namespaced_service_proxy(name, namespace, path = NULL,
      content_type = "*/*")

### connect_delete_namespaced_service_proxy()

Connect DELETE requests to proxy of Service


    api$connect_delete_namespaced_service_proxy(name, namespace,
      path = NULL)

### connect_options_namespaced_service_proxy()

Connect OPTIONS requests to proxy of Service


    api$connect_options_namespaced_service_proxy(name, namespace,
      path = NULL)

### connect_head_namespaced_service_proxy()

Connect HEAD requests to proxy of Service


    api$connect_head_namespaced_service_proxy(name, namespace, path = NULL)

### connect_get_namespaced_service_proxy_with_path()

Connect GET requests to proxy of Service


    api$connect_get_namespaced_service_proxy_with_path(name, namespace,
      path, path_query = NULL)

### connect_post_namespaced_service_proxy_with_path()

Connect POST requests to proxy of Service


    api$connect_post_namespaced_service_proxy_with_path(name, namespace,
      path, path_query = NULL)

### connect_put_namespaced_service_proxy_with_path()

Connect PUT requests to proxy of Service


    api$connect_put_namespaced_service_proxy_with_path(name, namespace,
      path, path_query = NULL)

### connect_patch_namespaced_service_proxy_with_path()

Connect PATCH requests to proxy of Service


    api$connect_patch_namespaced_service_proxy_with_path(name, namespace,
      path, path_query = NULL, content_type = "*/*")

### connect_delete_namespaced_service_proxy_with_path()

Connect DELETE requests to proxy of Service


    api$connect_delete_namespaced_service_proxy_with_path(name, namespace,
      path, path_query = NULL)

### connect_options_namespaced_service_proxy_with_path()

Connect OPTIONS requests to proxy of Service


    api$connect_options_namespaced_service_proxy_with_path(name, namespace,
      path, path_query = NULL)

### connect_head_namespaced_service_proxy_with_path()

Connect HEAD requests to proxy of Service


    api$connect_head_namespaced_service_proxy_with_path(name, namespace,
      path, path_query = NULL)

### read_namespaced_service_status()

Read status of the specified Service


    api$read_namespaced_service_status(name, namespace, pretty = NULL)

### replace_namespaced_service_status()

Replace status of the specified Service


    api$replace_namespaced_service_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_service_status()

Partially update status of the specified Service


    api$patch_namespaced_service_status(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### read_namespace()

Read the specified Namespace


    api$read_namespace(name, pretty = NULL)

### replace_namespace()

Replace the specified Namespace


    api$replace_namespace(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### patch_namespace()

Partially update the specified Namespace


    api$patch_namespace(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_namespace()

Delete a Namespace


    api$delete_namespace(name, pretty = NULL, dry_run = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### replace_namespace_finalize()

Replace finalize of the specified Namespace


    api$replace_namespace_finalize(name, body, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, pretty = NULL)

### read_namespace_status()

Read status of the specified Namespace


    api$read_namespace_status(name, pretty = NULL)

### replace_namespace_status()

Replace status of the specified Namespace


    api$replace_namespace_status(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### patch_namespace_status()

Partially update status of the specified Namespace


    api$patch_namespace_status(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### list_node()

List or watch objects of kind Node


    api$list_node(pretty = NULL, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### create_node()

Create a Node


    api$create_node(body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### delete_collection_node()

Delete collection of Node


    api$delete_collection_node(pretty = NULL, continue = NULL,
      dry_run = NULL, field_selector = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_node()

Read the specified Node


    api$read_node(name, pretty = NULL)

### replace_node()

Replace the specified Node


    api$replace_node(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### patch_node()

Partially update the specified Node


    api$patch_node(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_node()

Delete a Node


    api$delete_node(name, pretty = NULL, dry_run = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### connect_get_node_proxy()

Connect GET requests to proxy of Node


    api$connect_get_node_proxy(name, path = NULL)

### connect_post_node_proxy()

Connect POST requests to proxy of Node


    api$connect_post_node_proxy(name, path = NULL)

### connect_put_node_proxy()

Connect PUT requests to proxy of Node


    api$connect_put_node_proxy(name, path = NULL)

### connect_patch_node_proxy()

Connect PATCH requests to proxy of Node


    api$connect_patch_node_proxy(name, path = NULL, content_type = "*/*")

### connect_delete_node_proxy()

Connect DELETE requests to proxy of Node


    api$connect_delete_node_proxy(name, path = NULL)

### connect_options_node_proxy()

Connect OPTIONS requests to proxy of Node


    api$connect_options_node_proxy(name, path = NULL)

### connect_head_node_proxy()

Connect HEAD requests to proxy of Node


    api$connect_head_node_proxy(name, path = NULL)

### connect_get_node_proxy_with_path()

Connect GET requests to proxy of Node


    api$connect_get_node_proxy_with_path(name, path, path_query = NULL)

### connect_post_node_proxy_with_path()

Connect POST requests to proxy of Node


    api$connect_post_node_proxy_with_path(name, path, path_query = NULL)

### connect_put_node_proxy_with_path()

Connect PUT requests to proxy of Node


    api$connect_put_node_proxy_with_path(name, path, path_query = NULL)

### connect_patch_node_proxy_with_path()

Connect PATCH requests to proxy of Node


    api$connect_patch_node_proxy_with_path(name, path, path_query = NULL,
      content_type = "*/*")

### connect_delete_node_proxy_with_path()

Connect DELETE requests to proxy of Node


    api$connect_delete_node_proxy_with_path(name, path, path_query = NULL)

### connect_options_node_proxy_with_path()

Connect OPTIONS requests to proxy of Node


    api$connect_options_node_proxy_with_path(name, path, path_query = NULL)

### connect_head_node_proxy_with_path()

Connect HEAD requests to proxy of Node


    api$connect_head_node_proxy_with_path(name, path, path_query = NULL)

### read_node_status()

Read status of the specified Node


    api$read_node_status(name, pretty = NULL)

### replace_node_status()

Replace status of the specified Node


    api$replace_node_status(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### patch_node_status()

Partially update status of the specified Node


    api$patch_node_status(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### list_persistent_volume_claim_for_all_namespaces()

List or watch objects of kind PersistentVolumeClaim


    api$list_persistent_volume_claim_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_persistent_volume()

List or watch objects of kind PersistentVolume


    api$list_persistent_volume(pretty = NULL, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### create_persistent_volume()

Create a PersistentVolume


    api$create_persistent_volume(body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### delete_collection_persistent_volume()

Delete collection of PersistentVolume


    api$delete_collection_persistent_volume(pretty = NULL, continue = NULL,
      dry_run = NULL, field_selector = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_persistent_volume()

Read the specified PersistentVolume


    api$read_persistent_volume(name, pretty = NULL)

### replace_persistent_volume()

Replace the specified PersistentVolume


    api$replace_persistent_volume(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### patch_persistent_volume()

Partially update the specified PersistentVolume


    api$patch_persistent_volume(name, body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_persistent_volume()

Delete a PersistentVolume


    api$delete_persistent_volume(name, pretty = NULL, dry_run = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_persistent_volume_status()

Read status of the specified PersistentVolume


    api$read_persistent_volume_status(name, pretty = NULL)

### replace_persistent_volume_status()

Replace status of the specified PersistentVolume


    api$replace_persistent_volume_status(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_persistent_volume_status()

Partially update status of the specified PersistentVolume


    api$patch_persistent_volume_status(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### list_pod_for_all_namespaces()

List or watch objects of kind Pod


    api$list_pod_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_pod_template_for_all_namespaces()

List or watch objects of kind PodTemplate


    api$list_pod_template_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_replication_controller_for_all_namespaces()

List or watch objects of kind ReplicationController


    api$list_replication_controller_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_resource_quota_for_all_namespaces()

List or watch objects of kind ResourceQuota


    api$list_resource_quota_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_secret_for_all_namespaces()

List or watch objects of kind Secret


    api$list_secret_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_service_account_for_all_namespaces()

List or watch objects of kind ServiceAccount


    api$list_service_account_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### list_service_for_all_namespaces()

List or watch objects of kind Service


    api$list_service_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_config_map_list_for_all_namespaces()

Watch individual changes to a list of ConfigMap. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_config_map_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_endpoints_list_for_all_namespaces()

Watch individual changes to a list of Endpoints. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_endpoints_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_event_list_for_all_namespaces()

Watch individual changes to a list of Event. deprecated: use the 'watch'
parameter with a list operation instead


    api$watch_event_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_limit_range_list_for_all_namespaces()

Watch individual changes to a list of LimitRange. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_limit_range_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_namespace_list()

Watch individual changes to a list of Namespace. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_namespace_list(allow_watch_bookmarks = NULL, continue = NULL,
      field_selector = NULL, label_selector = NULL, limit = NULL,
      pretty = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_config_map_list()

Watch individual changes to a list of ConfigMap. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_namespaced_config_map_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_config_map()

Watch changes to an object of kind ConfigMap. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter


    api$watch_namespaced_config_map(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_endpoints_list()

Watch individual changes to a list of Endpoints. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_namespaced_endpoints_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_endpoints()

Watch changes to an object of kind Endpoints. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter


    api$watch_namespaced_endpoints(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_event_list()

Watch individual changes to a list of Event. deprecated: use the 'watch'
parameter with a list operation instead


    api$watch_namespaced_event_list(namespace, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_namespaced_event()

Watch changes to an object of kind Event. deprecated: use the 'watch'
parameter with a list operation instead, filtered to a single item with
the 'fieldSelector' parameter


    api$watch_namespaced_event(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_limit_range_list()

Watch individual changes to a list of LimitRange. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_namespaced_limit_range_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_limit_range()

Watch changes to an object of kind LimitRange. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter


    api$watch_namespaced_limit_range(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_persistent_volume_claim_list()

Watch individual changes to a list of PersistentVolumeClaim. deprecated:
use the 'watch' parameter with a list operation instead


    api$watch_namespaced_persistent_volume_claim_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_persistent_volume_claim()

Watch changes to an object of kind PersistentVolumeClaim. deprecated:
use the 'watch' parameter with a list operation instead, filtered to a
single item with the 'fieldSelector' parameter


    api$watch_namespaced_persistent_volume_claim(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_pod_list()

Watch individual changes to a list of Pod. deprecated: use the 'watch'
parameter with a list operation instead


    api$watch_namespaced_pod_list(namespace, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_namespaced_pod()

Watch changes to an object of kind Pod. deprecated: use the 'watch'
parameter with a list operation instead, filtered to a single item with
the 'fieldSelector' parameter


    api$watch_namespaced_pod(name, namespace, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_namespaced_pod_template_list()

Watch individual changes to a list of PodTemplate. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_namespaced_pod_template_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_pod_template()

Watch changes to an object of kind PodTemplate. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter


    api$watch_namespaced_pod_template(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_replication_controller_list()

Watch individual changes to a list of ReplicationController. deprecated:
use the 'watch' parameter with a list operation instead


    api$watch_namespaced_replication_controller_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_replication_controller()

Watch changes to an object of kind ReplicationController. deprecated:
use the 'watch' parameter with a list operation instead, filtered to a
single item with the 'fieldSelector' parameter


    api$watch_namespaced_replication_controller(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_resource_quota_list()

Watch individual changes to a list of ResourceQuota. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_namespaced_resource_quota_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_resource_quota()

Watch changes to an object of kind ResourceQuota. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter


    api$watch_namespaced_resource_quota(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_secret_list()

Watch individual changes to a list of Secret. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_namespaced_secret_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_secret()

Watch changes to an object of kind Secret. deprecated: use the 'watch'
parameter with a list operation instead, filtered to a single item with
the 'fieldSelector' parameter


    api$watch_namespaced_secret(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_service_account_list()

Watch individual changes to a list of ServiceAccount. deprecated: use
the 'watch' parameter with a list operation instead


    api$watch_namespaced_service_account_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_service_account()

Watch changes to an object of kind ServiceAccount. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter


    api$watch_namespaced_service_account(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_service_list()

Watch individual changes to a list of Service. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_namespaced_service_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_service()

Watch changes to an object of kind Service. deprecated: use the 'watch'
parameter with a list operation instead, filtered to a single item with
the 'fieldSelector' parameter


    api$watch_namespaced_service(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespace()

Watch changes to an object of kind Namespace. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter


    api$watch_namespace(name, allow_watch_bookmarks = NULL, continue = NULL,
      field_selector = NULL, label_selector = NULL, limit = NULL,
      pretty = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_node_list()

Watch individual changes to a list of Node. deprecated: use the 'watch'
parameter with a list operation instead


    api$watch_node_list(allow_watch_bookmarks = NULL, continue = NULL,
      field_selector = NULL, label_selector = NULL, limit = NULL,
      pretty = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_node()

Watch changes to an object of kind Node. deprecated: use the 'watch'
parameter with a list operation instead, filtered to a single item with
the 'fieldSelector' parameter


    api$watch_node(name, allow_watch_bookmarks = NULL, continue = NULL,
      field_selector = NULL, label_selector = NULL, limit = NULL,
      pretty = NULL, resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_persistent_volume_claim_list_for_all_namespaces()

Watch individual changes to a list of PersistentVolumeClaim. deprecated:
use the 'watch' parameter with a list operation instead


    api$watch_persistent_volume_claim_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_persistent_volume_list()

Watch individual changes to a list of PersistentVolume. deprecated: use
the 'watch' parameter with a list operation instead


    api$watch_persistent_volume_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_persistent_volume()

Watch changes to an object of kind PersistentVolume. deprecated: use the
'watch' parameter with a list operation instead, filtered to a single
item with the 'fieldSelector' parameter


    api$watch_persistent_volume(name, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_pod_list_for_all_namespaces()

Watch individual changes to a list of Pod. deprecated: use the 'watch'
parameter with a list operation instead


    api$watch_pod_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_pod_template_list_for_all_namespaces()

Watch individual changes to a list of PodTemplate. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_pod_template_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_replication_controller_list_for_all_namespaces()

Watch individual changes to a list of ReplicationController. deprecated:
use the 'watch' parameter with a list operation instead


    api$watch_replication_controller_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_resource_quota_list_for_all_namespaces()

Watch individual changes to a list of ResourceQuota. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_resource_quota_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_secret_list_for_all_namespaces()

Watch individual changes to a list of Secret. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_secret_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_service_account_list_for_all_namespaces()

Watch individual changes to a list of ServiceAccount. deprecated: use
the 'watch' parameter with a list operation instead


    api$watch_service_account_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_service_list_for_all_namespaces()

Watch individual changes to a list of Service. deprecated: use the
'watch' parameter with a list operation instead


    api$watch_service_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)
