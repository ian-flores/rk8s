# V1beta2ResourceSlice

ResourceSlice represents one or more resources in a pool of similar
resources, managed by a common driver. A pool may span more than one
ResourceSlice, and exactly how many ResourceSlices comprise a pool is
determined by the driver.

## Details

At the moment, the only supported resources are devices with attributes
and capacities. Each device in a given pool, regardless of how many
ResourceSlices, must have a unique name. The ResourceSlice in which a
device gets published may change over time. The unique identifier for a
device is the tuple \<driver name\>, \<pool name\>, \<device name\>.

Whenever a driver needs to update a pool, it increments the
pool.Spec.Pool.Generation number and updates all ResourceSlices with
that new number and new resource definitions. A consumer must only use
ResourceSlices with the highest generation number and ignore all others.

When allocating all resources in a pool matching certain criteria or
when looking for the best solution among several different alternatives,
a consumer should check the number of ResourceSlices in a pool (included
in each ResourceSlice) to determine whether its view of a pool is
complete and if not, should wait until the driver has completed updating
the pool.

For resources that are not local to a node, the node name is not set.
Instead, the driver may use a node selector to specify where the devices
are available.

This is an alpha type and requires enabling the
DynamicResourceAllocation feature gate.

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta2ResourceSlice$new(api_version = NULL, kind = NULL,
      metadata = NULL, spec = NULL)
    x <- V1beta2ResourceSlice$from_list(list(...))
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

  [V1beta2ResourceSliceSpec](https://ian-flores.github.io/rk8s/reference/V1beta2ResourceSliceSpec.md).
  Required.
