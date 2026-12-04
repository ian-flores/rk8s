# V1alpha1EvictionSpec

EvictionSpec is a specification of an Eviction.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha1EvictionSpec$new(target = NULL)
    x <- V1alpha1EvictionSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `target`:

  [V1alpha1EvictionTarget](https://ian-flores.github.io/rk8s/reference/V1alpha1EvictionTarget.md).
  Required.
