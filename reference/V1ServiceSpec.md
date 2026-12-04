# V1ServiceSpec

ServiceSpec describes the attributes that a user creates on a service.

## Constructor


    V1ServiceSpec$new(allocate_load_balancer_node_ports = NULL,
      cluster_ip = NULL, cluster_i_ps = NULL, external_i_ps = NULL,
      external_name = NULL, external_traffic_policy = NULL,
      health_check_node_port = NULL, internal_traffic_policy = NULL,
      ip_families = NULL, ip_family_policy = NULL,
      load_balancer_class = NULL, load_balancer_ip = NULL,
      load_balancer_source_ranges = NULL, ports = NULL,
      publish_not_ready_addresses = NULL, selector = NULL,
      session_affinity = NULL, session_affinity_config = NULL,
      traffic_distribution = NULL, type = NULL)
    x <- V1ServiceSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `allocate_load_balancer_node_ports`:

  Logical.

- `cluster_ip`:

  String.

- `cluster_i_ps`:

  List of strings.

- `external_i_ps`:

  List of strings.

- `external_name`:

  String.

- `external_traffic_policy`:

  String.

- `health_check_node_port`:

  Integer.

- `internal_traffic_policy`:

  String.

- `ip_families`:

  List of strings.

- `ip_family_policy`:

  String.

- `load_balancer_class`:

  String.

- `load_balancer_ip`:

  String.

- `load_balancer_source_ranges`:

  List of strings.

- `ports`:

  List of
  [V1ServicePort](https://ian-flores.github.io/rk8s/reference/V1ServicePort.md).

- `publish_not_ready_addresses`:

  Logical.

- `selector`:

  Named list of strings.

- `session_affinity`:

  String.

- `session_affinity_config`:

  [V1SessionAffinityConfig](https://ian-flores.github.io/rk8s/reference/V1SessionAffinityConfig.md).

- `traffic_distribution`:

  String.

- `type`:

  String.
