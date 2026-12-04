# V1alpha1EvictionRequestTarget

EvictionRequestTarget contains a reference to an object that should be
evicted.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha1EvictionRequestTarget$new(pod = NULL)
    x <- V1alpha1EvictionRequestTarget$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `pod`:

  [V1alpha1EvictionRequestPodReference](https://ian-flores.github.io/rk8s/reference/V1alpha1EvictionRequestPodReference.md).
