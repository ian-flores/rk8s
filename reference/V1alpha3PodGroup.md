# V1alpha3PodGroup

PodGroup represents a runtime instance of pods grouped together.
PodGroups are created by workload controllers (Job, LWS, JobSet, etc...)
from Workload.podGroupTemplates. PodGroup API enablement is toggled by
the GenericWorkload feature gate.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3PodGroup$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL, status = NULL)
    x <- V1alpha3PodGroup$from_list(list(...))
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

  [V1alpha3PodGroupSpec](https://ian-flores.github.io/rk8s/reference/V1alpha3PodGroupSpec.md).
  Required.

- `status`:

  [V1alpha3PodGroupStatus](https://ian-flores.github.io/rk8s/reference/V1alpha3PodGroupStatus.md).
