# V1RollingUpdateDaemonSet

Spec to control the desired behavior of daemon set rolling update.

## Constructor


    V1RollingUpdateDaemonSet$new(max_surge = NULL, max_unavailable = NULL)
    x <- V1RollingUpdateDaemonSet$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `max_surge`:

  [IntOrString](https://ian-flores.github.io/rk8s/reference/IntOrString.md).

- `max_unavailable`:

  [IntOrString](https://ian-flores.github.io/rk8s/reference/IntOrString.md).
