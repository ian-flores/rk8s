# V1beta1CompositeDisruptionMode

CompositeDisruptionMode defines how individual entities within a
composite pod group can be disrupted. Exactly one mode must be set.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1beta1CompositeDisruptionMode$new(all = NULL, single = NULL)
    x <- V1beta1CompositeDisruptionMode$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `all`:

  [V1beta1AllCompositeDisruptionMode](https://ian-flores.github.io/rk8s/reference/V1beta1AllCompositeDisruptionMode.md).

- `single`:

  [V1beta1SingleCompositeDisruptionMode](https://ian-flores.github.io/rk8s/reference/V1beta1SingleCompositeDisruptionMode.md).
