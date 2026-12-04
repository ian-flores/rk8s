# V1alpha3CompositeGangSchedulingPolicy

CompositeGangSchedulingPolicy indicates that the groups belonging to the
composite group should be scheduled using all-or-nothing semantics.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3CompositeGangSchedulingPolicy$new(min_group_count = NULL)
    x <- V1alpha3CompositeGangSchedulingPolicy$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `min_group_count`:

  Integer. Required.
