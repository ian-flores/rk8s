# V1alpha1EvictionRequestPodReference

EvictionRequestPodReference contains enough information to locate the
referenced pod inside the same namespace.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha1EvictionRequestPodReference$new(name = NULL, uid = NULL)
    x <- V1alpha1EvictionRequestPodReference$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `name`:

  String. Required.

- `uid`:

  String. Required.
