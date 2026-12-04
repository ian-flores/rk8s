# V1alpha3CompositePodGroup

CompositePodGroup represents a runtime instance of pod groups grouped
together. CompositePodGroups are created by workload controllers (LWS,
JobSet, etc...) from Workload.compositePodGroupTemplates.
CompositePodGroup API enablement is toggled by the CompositePodGroup
feature gate.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3CompositePodGroup$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL, status = NULL)
    x <- V1alpha3CompositePodGroup$from_list(list(...))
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

  [V1alpha3CompositePodGroupSpec](https://ian-flores.github.io/rk8s/reference/V1alpha3CompositePodGroupSpec.md).
  Required.

- `status`:

  [V1alpha3CompositePodGroupStatus](https://ian-flores.github.io/rk8s/reference/V1alpha3CompositePodGroupStatus.md).
