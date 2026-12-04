# V1alpha3BasicSchedulingPolicy

BasicSchedulingPolicy indicates that standard Kubernetes scheduling
behavior should be used.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3BasicSchedulingPolicy$new(value = NULL)
    x <- V1alpha3BasicSchedulingPolicy$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `value`:

  The value as sent on the wire (a string, number or list).
