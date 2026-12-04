# V1Service

Service is a named abstraction of software service (for example, mysql)
consisting of local port (for example 3306) that the proxy listens on,
and the selector that determines which pods will answer requests sent
through the proxy.

## Constructor


    V1Service$new(api_version = NULL, kind = NULL, metadata = NULL,
      spec = NULL, status = NULL)
    x <- V1Service$from_list(list(...))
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

  [V1ServiceSpec](https://ian-flores.github.io/rk8s/reference/V1ServiceSpec.md).

- `status`:

  [V1ServiceStatus](https://ian-flores.github.io/rk8s/reference/V1ServiceStatus.md).
