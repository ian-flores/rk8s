# V1LifecycleHandler

LifecycleHandler defines a specific action that should be taken in a
lifecycle hook. One and only one of the fields, except TCPSocket must be
specified.

## Constructor


    V1LifecycleHandler$new(exec = NULL, http_get = NULL, sleep = NULL,
      tcp_socket = NULL)
    x <- V1LifecycleHandler$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `exec`:

  [V1ExecAction](https://ian-flores.github.io/rk8s/reference/V1ExecAction.md).

- `http_get`:

  [V1HTTPGetAction](https://ian-flores.github.io/rk8s/reference/V1HTTPGetAction.md).

- `sleep`:

  [V1SleepAction](https://ian-flores.github.io/rk8s/reference/V1SleepAction.md).

- `tcp_socket`:

  [V1TCPSocketAction](https://ian-flores.github.io/rk8s/reference/V1TCPSocketAction.md).
