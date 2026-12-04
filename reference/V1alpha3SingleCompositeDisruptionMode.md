# V1alpha3SingleCompositeDisruptionMode

SingleCompositeDisruptionMode means that individual children of a
CompositePodGroup can be disrupted or preempted independently.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3SingleCompositeDisruptionMode$new(value = NULL)
    x <- V1alpha3SingleCompositeDisruptionMode$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `value`:

  The value as sent on the wire (a string, number or list).
