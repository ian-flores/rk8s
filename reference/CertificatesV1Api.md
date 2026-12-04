# CertificatesV1Api

Typed client for the `CertificatesV1` operations of the Kubernetes API.

## Constructor


    api <- CertificatesV1Api$new(api_client = ApiClient$new())

See
[rk8s_api_classes](https://ian-flores.github.io/rk8s/reference/rk8s_api_classes.md)
for the arguments the methods share.

## Methods

### get_api_resources()

Get available resources


    api$get_api_resources()

### list_certificate_signing_request()

List or watch objects of kind CertificateSigningRequest


    api$list_certificate_signing_request(pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_certificate_signing_request()

Create a CertificateSigningRequest


    api$create_certificate_signing_request(body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### delete_collection_certificate_signing_request()

Delete collection of CertificateSigningRequest


    api$delete_collection_certificate_signing_request(pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_certificate_signing_request()

Read the specified CertificateSigningRequest


    api$read_certificate_signing_request(name, pretty = NULL)

### replace_certificate_signing_request()

Replace the specified CertificateSigningRequest


    api$replace_certificate_signing_request(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_certificate_signing_request()

Partially update the specified CertificateSigningRequest


    api$patch_certificate_signing_request(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_certificate_signing_request()

Delete a CertificateSigningRequest


    api$delete_certificate_signing_request(name, pretty = NULL,
      dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_certificate_signing_request_approval()

Read approval of the specified CertificateSigningRequest


    api$read_certificate_signing_request_approval(name, pretty = NULL)

### replace_certificate_signing_request_approval()

Replace approval of the specified CertificateSigningRequest


    api$replace_certificate_signing_request_approval(name, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_certificate_signing_request_approval()

Partially update approval of the specified CertificateSigningRequest


    api$patch_certificate_signing_request_approval(name, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### read_certificate_signing_request_status()

Read status of the specified CertificateSigningRequest


    api$read_certificate_signing_request_status(name, pretty = NULL)

### replace_certificate_signing_request_status()

Replace status of the specified CertificateSigningRequest


    api$replace_certificate_signing_request_status(name, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_certificate_signing_request_status()

Partially update status of the specified CertificateSigningRequest


    api$patch_certificate_signing_request_status(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### list_cluster_trust_bundle()

List or watch objects of kind ClusterTrustBundle. Added in Kubernetes
1.37.


    api$list_cluster_trust_bundle(pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_cluster_trust_bundle()

Create a ClusterTrustBundle. Added in Kubernetes 1.37.


    api$create_cluster_trust_bundle(body, pretty = NULL, dry_run = NULL,
      field_manager = NULL, field_validation = NULL)

### delete_collection_cluster_trust_bundle()

Delete collection of ClusterTrustBundle. Added in Kubernetes 1.37.


    api$delete_collection_cluster_trust_bundle(pretty = NULL,
      continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_cluster_trust_bundle()

Read the specified ClusterTrustBundle. Added in Kubernetes 1.37.


    api$read_cluster_trust_bundle(name, pretty = NULL)

### replace_cluster_trust_bundle()

Replace the specified ClusterTrustBundle. Added in Kubernetes 1.37.


    api$replace_cluster_trust_bundle(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL)

### patch_cluster_trust_bundle()

Partially update the specified ClusterTrustBundle. Added in Kubernetes
1.37.


    api$patch_cluster_trust_bundle(name, body, pretty = NULL,
      dry_run = NULL, field_manager = NULL, field_validation = NULL,
      force = NULL, content_type = "application/json-patch+json")

### delete_cluster_trust_bundle()

Delete a ClusterTrustBundle. Added in Kubernetes 1.37.


    api$delete_cluster_trust_bundle(name, pretty = NULL, dry_run = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### list_namespaced_pod_certificate_request()

List or watch objects of kind PodCertificateRequest. Added in Kubernetes
1.37.


    api$list_namespaced_pod_certificate_request(namespace, pretty = NULL,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### create_namespaced_pod_certificate_request()

Create a PodCertificateRequest. Added in Kubernetes 1.37.


    api$create_namespaced_pod_certificate_request(namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### delete_collection_namespaced_pod_certificate_request()

Delete collection of PodCertificateRequest. Added in Kubernetes 1.37.


    api$delete_collection_namespaced_pod_certificate_request(namespace,
      pretty = NULL, continue = NULL, dry_run = NULL, field_selector = NULL,
      grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      label_selector = NULL, limit = NULL, orphan_dependents = NULL,
      propagation_policy = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, body = NULL)

### read_namespaced_pod_certificate_request()

Read the specified PodCertificateRequest. Added in Kubernetes 1.37.


    api$read_namespaced_pod_certificate_request(name, namespace,
      pretty = NULL)

### replace_namespaced_pod_certificate_request()

Replace the specified PodCertificateRequest. Added in Kubernetes 1.37.


    api$replace_namespaced_pod_certificate_request(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_pod_certificate_request()

Partially update the specified PodCertificateRequest. Added in
Kubernetes 1.37.


    api$patch_namespaced_pod_certificate_request(name, namespace, body,
      pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### delete_namespaced_pod_certificate_request()

Delete a PodCertificateRequest. Added in Kubernetes 1.37.


    api$delete_namespaced_pod_certificate_request(name, namespace,
      pretty = NULL, dry_run = NULL, grace_period_seconds = NULL,
      ignore_store_read_error_with_cluster_breaking_potential = NULL,
      orphan_dependents = NULL, propagation_policy = NULL, body = NULL)

### read_namespaced_pod_certificate_request_status()

Read status of the specified PodCertificateRequest. Added in Kubernetes
1.37.


    api$read_namespaced_pod_certificate_request_status(name, namespace,
      pretty = NULL)

### replace_namespaced_pod_certificate_request_status()

Replace status of the specified PodCertificateRequest. Added in
Kubernetes 1.37.


    api$replace_namespaced_pod_certificate_request_status(name, namespace,
      body, pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL)

### patch_namespaced_pod_certificate_request_status()

Partially update status of the specified PodCertificateRequest. Added in
Kubernetes 1.37.


    api$patch_namespaced_pod_certificate_request_status(name, namespace,
      body, pretty = NULL, dry_run = NULL, field_manager = NULL,
      field_validation = NULL, force = NULL,
      content_type = "application/json-patch+json")

### list_pod_certificate_request_for_all_namespaces()

List or watch objects of kind PodCertificateRequest. Added in Kubernetes
1.37.


    api$list_pod_certificate_request_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_certificate_signing_request_list()

Watch individual changes to a list of CertificateSigningRequest.
deprecated: use the 'watch' parameter with a list operation instead


    api$watch_certificate_signing_request_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_certificate_signing_request()

Watch changes to an object of kind CertificateSigningRequest.
deprecated: use the 'watch' parameter with a list operation instead,
filtered to a single item with the 'fieldSelector' parameter


    api$watch_certificate_signing_request(name,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_cluster_trust_bundle_list()

Watch individual changes to a list of ClusterTrustBundle. deprecated:
use the 'watch' parameter with a list operation instead. Added in
Kubernetes 1.37.


    api$watch_cluster_trust_bundle_list(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_cluster_trust_bundle()

Watch changes to an object of kind ClusterTrustBundle. deprecated: use
the 'watch' parameter with a list operation instead, filtered to a
single item with the 'fieldSelector' parameter. Added in Kubernetes
1.37.


    api$watch_cluster_trust_bundle(name, allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)

### watch_namespaced_pod_certificate_request_list()

Watch individual changes to a list of PodCertificateRequest. deprecated:
use the 'watch' parameter with a list operation instead. Added in
Kubernetes 1.37.


    api$watch_namespaced_pod_certificate_request_list(namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_namespaced_pod_certificate_request()

Watch changes to an object of kind PodCertificateRequest. deprecated:
use the 'watch' parameter with a list operation instead, filtered to a
single item with the 'fieldSelector' parameter. Added in Kubernetes
1.37.


    api$watch_namespaced_pod_certificate_request(name, namespace,
      allow_watch_bookmarks = NULL, continue = NULL, field_selector = NULL,
      label_selector = NULL, limit = NULL, pretty = NULL,
      resource_version = NULL, resource_version_match = NULL,
      send_initial_events = NULL, shard_selector = NULL,
      timeout_seconds = NULL, watch = NULL)

### watch_pod_certificate_request_list_for_all_namespaces()

Watch individual changes to a list of PodCertificateRequest. deprecated:
use the 'watch' parameter with a list operation instead. Added in
Kubernetes 1.37.


    api$watch_pod_certificate_request_list_for_all_namespaces(allow_watch_bookmarks = NULL,
      continue = NULL, field_selector = NULL, label_selector = NULL,
      limit = NULL, pretty = NULL, resource_version = NULL,
      resource_version_match = NULL, send_initial_events = NULL,
      shard_selector = NULL, timeout_seconds = NULL, watch = NULL)
