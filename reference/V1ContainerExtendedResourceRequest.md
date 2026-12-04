# V1ContainerExtendedResourceRequest

ContainerExtendedResourceRequest has the mapping of container name,
extended resource name to the device request name.

## Details

Added in Kubernetes 1.34; clusters on older releases don't serve it.

## Constructor


    V1ContainerExtendedResourceRequest$new(container_name = NULL,
      request_name = NULL, resource_name = NULL)
    x <- V1ContainerExtendedResourceRequest$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `container_name`:

  String. Required.

- `request_name`:

  String. Required.

- `resource_name`:

  String. Required.
