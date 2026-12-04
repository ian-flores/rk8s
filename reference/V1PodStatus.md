# V1PodStatus

PodStatus represents information about the status of a pod. Status may
trail the actual state of a system, especially if the node that hosts
the pod cannot contact the control plane.

## Constructor


    V1PodStatus$new(allocated_resources = NULL, conditions = NULL,
      container_statuses = NULL, ephemeral_container_statuses = NULL,
      extended_resource_claim_status = NULL, host_ip = NULL,
      host_i_ps = NULL, init_container_statuses = NULL, message = NULL,
      node_allocatable_resource_claim_statuses = NULL,
      nominated_node_name = NULL, observed_generation = NULL, phase = NULL,
      pod_ip = NULL, pod_i_ps = NULL, qos_class = NULL, reason = NULL,
      resize = NULL, resource_claim_statuses = NULL, resources = NULL,
      start_time = NULL, volume_health = NULL)
    x <- V1PodStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `allocated_resources`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `conditions`:

  List of
  [V1PodCondition](https://ian-flores.github.io/rk8s/reference/V1PodCondition.md).

- `container_statuses`:

  List of
  [V1ContainerStatus](https://ian-flores.github.io/rk8s/reference/V1ContainerStatus.md).

- `ephemeral_container_statuses`:

  List of
  [V1ContainerStatus](https://ian-flores.github.io/rk8s/reference/V1ContainerStatus.md).

- `extended_resource_claim_status`:

  [V1PodExtendedResourceClaimStatus](https://ian-flores.github.io/rk8s/reference/V1PodExtendedResourceClaimStatus.md).

- `host_ip`:

  String.

- `host_i_ps`:

  List of
  [V1HostIP](https://ian-flores.github.io/rk8s/reference/V1HostIP.md).

- `init_container_statuses`:

  List of
  [V1ContainerStatus](https://ian-flores.github.io/rk8s/reference/V1ContainerStatus.md).

- `message`:

  String.

- `node_allocatable_resource_claim_statuses`:

  List of
  [V1NodeAllocatableResourceClaimStatus](https://ian-flores.github.io/rk8s/reference/V1NodeAllocatableResourceClaimStatus.md).

- `nominated_node_name`:

  String.

- `observed_generation`:

  Integer.

- `phase`:

  String.

- `pod_ip`:

  String.

- `pod_i_ps`:

  List of
  [V1PodIP](https://ian-flores.github.io/rk8s/reference/V1PodIP.md).

- `qos_class`:

  String.

- `reason`:

  String.

- `resize`:

  String.

- `resource_claim_statuses`:

  List of
  [V1PodResourceClaimStatus](https://ian-flores.github.io/rk8s/reference/V1PodResourceClaimStatus.md).

- `resources`:

  [V1ResourceRequirements](https://ian-flores.github.io/rk8s/reference/V1ResourceRequirements.md).

- `start_time`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `volume_health`:

  List of
  [V1PodVolumeHealth](https://ian-flores.github.io/rk8s/reference/V1PodVolumeHealth.md).
