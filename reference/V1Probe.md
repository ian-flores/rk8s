# V1Probe

Probe describes a health check to be performed against a container to
determine whether it is alive or ready to receive traffic.

## Constructor


    V1Probe$new(exec = NULL, failure_threshold = NULL, grpc = NULL,
      http_get = NULL, initial_delay_seconds = NULL, period_seconds = NULL,
      success_threshold = NULL, tcp_socket = NULL,
      termination_grace_period_seconds = NULL, timeout_seconds = NULL)
    x <- V1Probe$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `exec`:

  [V1ExecAction](https://ian-flores.github.io/rk8s/reference/V1ExecAction.md).

- `failure_threshold`:

  Integer.

- `grpc`:

  [V1GRPCAction](https://ian-flores.github.io/rk8s/reference/V1GRPCAction.md).

- `http_get`:

  [V1HTTPGetAction](https://ian-flores.github.io/rk8s/reference/V1HTTPGetAction.md).

- `initial_delay_seconds`:

  Integer.

- `period_seconds`:

  Integer.

- `success_threshold`:

  Integer.

- `tcp_socket`:

  [V1TCPSocketAction](https://ian-flores.github.io/rk8s/reference/V1TCPSocketAction.md).

- `termination_grace_period_seconds`:

  Integer.

- `timeout_seconds`:

  Integer.
