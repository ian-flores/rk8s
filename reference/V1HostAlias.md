# V1HostAlias

HostAlias holds the mapping between IP and hostnames that will be
injected as an entry in the pod's hosts file.

## Constructor


    V1HostAlias$new(hostnames = NULL, ip = NULL)
    x <- V1HostAlias$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `hostnames`:

  List of strings.

- `ip`:

  String. Required.
