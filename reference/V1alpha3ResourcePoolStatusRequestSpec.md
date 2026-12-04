# V1alpha3ResourcePoolStatusRequestSpec

ResourcePoolStatusRequestSpec defines the filters for the pool status
request.

## Details

Added in Kubernetes 1.36; clusters on older releases don't serve it.

## Constructor


    V1alpha3ResourcePoolStatusRequestSpec$new(default_partition_type_attribute = NULL,
      driver = NULL, limit = NULL, pool_name = NULL)
    x <- V1alpha3ResourcePoolStatusRequestSpec$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `default_partition_type_attribute`:

  String.

- `driver`:

  String. Required.

- `limit`:

  Integer.

- `pool_name`:

  String.
