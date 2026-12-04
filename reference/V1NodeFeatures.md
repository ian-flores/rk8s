# V1NodeFeatures

NodeFeatures describes the set of features implemented by the CRI
implementation. The features contained in the NodeFeatures should depend
only on the cri implementation independent of runtime handlers.

## Details

Added in Kubernetes 1.31; clusters on older releases don't serve it.

## Constructor


    V1NodeFeatures$new(supplemental_groups_policy = NULL)
    x <- V1NodeFeatures$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `supplemental_groups_policy`:

  Logical.
