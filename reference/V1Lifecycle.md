# V1Lifecycle

Lifecycle describes actions that the management system should take in
response to container lifecycle events. For the PostStart and PreStop
lifecycle handlers, management of the container blocks until the action
is complete, unless the container process fails, in which case the
handler is aborted.

## Constructor


    V1Lifecycle$new(post_start = NULL, pre_stop = NULL, stop_signal = NULL)
    x <- V1Lifecycle$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `post_start`:

  [V1LifecycleHandler](https://ian-flores.github.io/rk8s/reference/V1LifecycleHandler.md).

- `pre_stop`:

  [V1LifecycleHandler](https://ian-flores.github.io/rk8s/reference/V1LifecycleHandler.md).

- `stop_signal`:

  String.
