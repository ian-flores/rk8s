# V1PodSpec

PodSpec is a description of a pod.

## Constructor


    V1PodSpec$new(active_deadline_seconds = NULL, affinity = NULL,
      automount_service_account_token = NULL, containers = NULL,
      dns_config = NULL, dns_policy = NULL, enable_service_links = NULL,
      ephemeral_containers = NULL, eviction_responders = NULL,
      host_aliases = NULL, host_ipc = NULL, host_network = NULL,
      host_pid = NULL, host_users = NULL, hostname = NULL,
      hostname_override = NULL, image_pull_secrets = NULL,
      init_containers = NULL, node_name = NULL, node_selector = NULL,
      os = NULL, overhead = NULL, preemption_policy = NULL, priority = NULL,
      priority_class_name = NULL, readiness_gates = NULL,
      resource_claims = NULL, resources = NULL, restart_policy = NULL,
      runtime_class_name = NULL, scheduler_name = NULL,
      scheduling_gates = NULL, scheduling_group = NULL,
      security_context = NULL, service_account = NULL,
      service_account_name = NULL, set_hostname_as_fqdn = NULL,
      share_process_namespace = NULL, subdomain = NULL,
      termination_grace_period_seconds = NULL, tolerations = NULL,
      topology_spread_constraints = NULL, volumes = NULL)
    x <- V1PodSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `active_deadline_seconds`:

  Integer.

- `affinity`:

  [V1Affinity](https://ian-flores.github.io/rk8s/reference/V1Affinity.md).

- `automount_service_account_token`:

  Logical.

- `containers`:

  List of
  [V1Container](https://ian-flores.github.io/rk8s/reference/V1Container.md).
  Required.

- `dns_config`:

  [V1PodDNSConfig](https://ian-flores.github.io/rk8s/reference/V1PodDNSConfig.md).

- `dns_policy`:

  String.

- `enable_service_links`:

  Logical.

- `ephemeral_containers`:

  List of
  [V1EphemeralContainer](https://ian-flores.github.io/rk8s/reference/V1EphemeralContainer.md).

- `eviction_responders`:

  List of
  [V1EvictionResponder](https://ian-flores.github.io/rk8s/reference/V1EvictionResponder.md).

- `host_aliases`:

  List of
  [V1HostAlias](https://ian-flores.github.io/rk8s/reference/V1HostAlias.md).

- `host_ipc`:

  Logical.

- `host_network`:

  Logical.

- `host_pid`:

  Logical.

- `host_users`:

  Logical.

- `hostname`:

  String.

- `hostname_override`:

  String.

- `image_pull_secrets`:

  List of
  [V1LocalObjectReference](https://ian-flores.github.io/rk8s/reference/V1LocalObjectReference.md).

- `init_containers`:

  List of
  [V1Container](https://ian-flores.github.io/rk8s/reference/V1Container.md).

- `node_name`:

  String.

- `node_selector`:

  Named list of strings.

- `os`:

  [V1PodOS](https://ian-flores.github.io/rk8s/reference/V1PodOS.md).

- `overhead`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `preemption_policy`:

  String.

- `priority`:

  Integer.

- `priority_class_name`:

  String.

- `readiness_gates`:

  List of
  [V1PodReadinessGate](https://ian-flores.github.io/rk8s/reference/V1PodReadinessGate.md).

- `resource_claims`:

  List of
  [V1PodResourceClaim](https://ian-flores.github.io/rk8s/reference/V1PodResourceClaim.md).

- `resources`:

  [V1ResourceRequirements](https://ian-flores.github.io/rk8s/reference/V1ResourceRequirements.md).

- `restart_policy`:

  String.

- `runtime_class_name`:

  String.

- `scheduler_name`:

  String.

- `scheduling_gates`:

  List of
  [V1PodSchedulingGate](https://ian-flores.github.io/rk8s/reference/V1PodSchedulingGate.md).

- `scheduling_group`:

  [V1PodSchedulingGroup](https://ian-flores.github.io/rk8s/reference/V1PodSchedulingGroup.md).

- `security_context`:

  [V1PodSecurityContext](https://ian-flores.github.io/rk8s/reference/V1PodSecurityContext.md).

- `service_account`:

  String.

- `service_account_name`:

  String.

- `set_hostname_as_fqdn`:

  Logical.

- `share_process_namespace`:

  Logical.

- `subdomain`:

  String.

- `termination_grace_period_seconds`:

  Integer.

- `tolerations`:

  List of
  [V1Toleration](https://ian-flores.github.io/rk8s/reference/V1Toleration.md).

- `topology_spread_constraints`:

  List of
  [V1TopologySpreadConstraint](https://ian-flores.github.io/rk8s/reference/V1TopologySpreadConstraint.md).

- `volumes`:

  List of
  [V1Volume](https://ian-flores.github.io/rk8s/reference/V1Volume.md).
