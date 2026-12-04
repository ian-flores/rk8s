# V1alpha3DisruptionMode

DisruptionMode defines how individual entities within a group can be
disrupted. Exactly one mode can be set.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3DisruptionMode$new(all = NULL, single = NULL)
    x <- V1alpha3DisruptionMode$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `all`:

  [V1alpha3AllDisruptionMode](https://ian-flores.github.io/rk8s/reference/V1alpha3AllDisruptionMode.md).

- `single`:

  [V1alpha3SingleDisruptionMode](https://ian-flores.github.io/rk8s/reference/V1alpha3SingleDisruptionMode.md).
