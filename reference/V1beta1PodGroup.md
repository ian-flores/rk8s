# V1beta1PodGroup

PodGroup represents a runtime instance of pods grouped together.
PodGroups are created by workload controllers (Job, LWS, JobSet, etc...)
from Workload.podGroupTemplates. PodGroup API enablement is toggled by
the GenericWorkload feature gate.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1beta1PodGroup$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL, status = NULL)
    x <- V1beta1PodGroup$from_list(list(...))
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

  [V1beta1PodGroupSpec](https://ian-flores.github.io/rk8s/reference/V1beta1PodGroupSpec.md).
  Required.

- `status`:

  [V1beta1PodGroupStatus](https://ian-flores.github.io/rk8s/reference/V1beta1PodGroupStatus.md).
