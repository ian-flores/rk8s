# V1alpha3CompositeDisruptionMode

CompositeDisruptionMode defines how individual entities within a
composite pod group can be disrupted. Exactly one mode must be set.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3CompositeDisruptionMode$new(all = NULL, single = NULL)
    x <- V1alpha3CompositeDisruptionMode$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `all`:

  [V1alpha3AllCompositeDisruptionMode](https://ian-flores.github.io/rk8s/reference/V1alpha3AllCompositeDisruptionMode.md).

- `single`:

  [V1alpha3SingleCompositeDisruptionMode](https://ian-flores.github.io/rk8s/reference/V1alpha3SingleCompositeDisruptionMode.md).
