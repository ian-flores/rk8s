# V1beta1CompositePodGroupSchedulingPolicy

CompositePodGroupSchedulingPolicy defines the scheduling configuration
for a CompositePodGroup. Exactly one policy must be set.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1beta1CompositePodGroupSchedulingPolicy$new(basic = NULL, gang = NULL)
    x <- V1beta1CompositePodGroupSchedulingPolicy$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `basic`:

  [V1beta1CompositeBasicSchedulingPolicy](https://ian-flores.github.io/rk8s/reference/V1beta1CompositeBasicSchedulingPolicy.md).

- `gang`:

  [V1beta1CompositeGangSchedulingPolicy](https://ian-flores.github.io/rk8s/reference/V1beta1CompositeGangSchedulingPolicy.md).
