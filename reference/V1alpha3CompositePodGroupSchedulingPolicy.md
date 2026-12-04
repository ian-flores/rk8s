# V1alpha3CompositePodGroupSchedulingPolicy

CompositePodGroupSchedulingPolicy defines the scheduling configuration
for a CompositePodGroup. Exactly one policy must be set.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3CompositePodGroupSchedulingPolicy$new(basic = NULL, gang = NULL)
    x <- V1alpha3CompositePodGroupSchedulingPolicy$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `basic`:

  [V1alpha3CompositeBasicSchedulingPolicy](https://ian-flores.github.io/rk8s/reference/V1alpha3CompositeBasicSchedulingPolicy.md).

- `gang`:

  [V1alpha3CompositeGangSchedulingPolicy](https://ian-flores.github.io/rk8s/reference/V1alpha3CompositeGangSchedulingPolicy.md).
