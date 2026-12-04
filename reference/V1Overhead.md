# V1Overhead

Overhead structure represents the resource overhead associated with
running a pod.

## Constructor


    V1Overhead$new(pod_fixed = NULL)
    x <- V1Overhead$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `pod_fixed`:

  Named list of
  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).
