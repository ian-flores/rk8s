# V1beta1PodGroupSchedulingPolicy

PodGroupSchedulingPolicy defines the scheduling configuration for a
PodGroup. Exactly one policy must be set. The policy is chosen at
creation time by setting either the Basic or Gang field. The PodGroup
may not change policy after creation. Fields within chosen policy may be
updated after creation when their individual fields allow it.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1beta1PodGroupSchedulingPolicy$new(basic = NULL, gang = NULL)
    x <- V1beta1PodGroupSchedulingPolicy$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `basic`:

  [V1beta1BasicSchedulingPolicy](https://ian-flores.github.io/rk8s/reference/V1beta1BasicSchedulingPolicy.md).

- `gang`:

  [V1beta1GangSchedulingPolicy](https://ian-flores.github.io/rk8s/reference/V1beta1GangSchedulingPolicy.md).
