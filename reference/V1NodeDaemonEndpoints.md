# V1NodeDaemonEndpoints

NodeDaemonEndpoints lists ports opened by daemons running on the Node.

## Constructor


    V1NodeDaemonEndpoints$new(kubelet_endpoint = NULL)
    x <- V1NodeDaemonEndpoints$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `kubelet_endpoint`:

  [V1DaemonEndpoint](https://ian-flores.github.io/rk8s/reference/V1DaemonEndpoint.md).
