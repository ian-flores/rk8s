# V1beta1ResourcePool

ResourcePool describes the pool that ResourceSlices belong to.

## Details

Added in Kubernetes 1.32; clusters on older releases don't serve it.

## Constructor


    V1beta1ResourcePool$new(generation = NULL, name = NULL,
      resource_slice_count = NULL)
    x <- V1beta1ResourcePool$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `generation`:

  Integer. Required.

- `name`:

  String. Required.

- `resource_slice_count`:

  Integer. Required.
