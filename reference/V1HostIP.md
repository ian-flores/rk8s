# V1HostIP

HostIP represents a single IP address allocated to the host.

## Details

Added in Kubernetes 1.28; clusters on older releases don't serve it.

## Constructor


    V1HostIP$new(ip = NULL)
    x <- V1HostIP$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `ip`:

  String. Required.
