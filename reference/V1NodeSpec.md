# V1NodeSpec

NodeSpec describes the attributes that a node is created with.

## Constructor


    V1NodeSpec$new(config_source = NULL, external_id = NULL,
      pod_cidr = NULL, pod_cid_rs = NULL, pod_preemption_policy = NULL,
      provider_id = NULL, taints = NULL, unschedulable = NULL)
    x <- V1NodeSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `config_source`:

  [V1NodeConfigSource](https://ian-flores.github.io/rk8s/reference/V1NodeConfigSource.md).

- `external_id`:

  String.

- `pod_cidr`:

  String.

- `pod_cid_rs`:

  List of strings.

- `pod_preemption_policy`:

  [V1NodePodPreemptionPolicy](https://ian-flores.github.io/rk8s/reference/V1NodePodPreemptionPolicy.md).

- `provider_id`:

  String.

- `taints`:

  List of
  [V1Taint](https://ian-flores.github.io/rk8s/reference/V1Taint.md).

- `unschedulable`:

  Logical.
