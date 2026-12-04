# V1alpha3Workload

Workload allows for expressing scheduling constraints that should be
used when managing the lifecycle of workloads from the scheduling
perspective, including scheduling, preemption, eviction and other
phases. Workload API enablement is toggled by the GenericWorkload
feature gate.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3Workload$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL)
    x <- V1alpha3Workload$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `spec`:

  [V1alpha3WorkloadSpec](https://ian-flores.github.io/rk8s/reference/V1alpha3WorkloadSpec.md).
  Required.
