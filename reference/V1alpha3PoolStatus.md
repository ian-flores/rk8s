# V1alpha3PoolStatus

PoolStatus contains status information for a single resource pool.

## Details

Added in Kubernetes 1.36; clusters on older releases don't serve it.

## Constructor


    V1alpha3PoolStatus$new(allocated_devices = NULL,
      available_devices = NULL, driver = NULL, generation = NULL,
      node_name = NULL, partition_summary = NULL, pool_name = NULL,
      resource_slice_count = NULL, shareable_summary = NULL,
      total_devices = NULL, unavailable_devices = NULL,
      validation_error = NULL)
    x <- V1alpha3PoolStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `allocated_devices`:

  Integer.

- `available_devices`:

  Integer.

- `driver`:

  String. Required.

- `generation`:

  Integer. Required.

- `node_name`:

  String.

- `partition_summary`:

  List of
  [V1alpha3PartitionTypeStatus](https://ian-flores.github.io/rk8s/reference/V1alpha3PartitionTypeStatus.md).

- `pool_name`:

  String. Required.

- `resource_slice_count`:

  Integer.

- `shareable_summary`:

  [V1alpha3ShareableSummaryStatus](https://ian-flores.github.io/rk8s/reference/V1alpha3ShareableSummaryStatus.md).

- `total_devices`:

  Integer.

- `unavailable_devices`:

  Integer.

- `validation_error`:

  String.
