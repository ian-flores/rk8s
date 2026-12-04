# V1DaemonSet

DaemonSet represents the configuration of a daemon set.

## Constructor


    V1DaemonSet$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL, status = NULL)
    x <- V1DaemonSet$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `spec`:

  [V1DaemonSetSpec](https://ian-flores.github.io/rk8s/reference/V1DaemonSetSpec.md).
  Required.

- `status`:

  [V1DaemonSetStatus](https://ian-flores.github.io/rk8s/reference/V1DaemonSetStatus.md).
