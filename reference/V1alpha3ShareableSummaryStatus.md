# V1alpha3ShareableSummaryStatus

ShareableSummaryStatus reports aggregate capacity for a pool that
contains devices with AllowMultipleAllocations.

## Details

Added in Kubernetes 1.37; clusters on older releases don't serve it.

## Constructor


    V1alpha3ShareableSummaryStatus$new(capacity = NULL,
      fully_available_devices = NULL, partially_available_devices = NULL)
    x <- V1alpha3ShareableSummaryStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `capacity`:

  List of
  [V1alpha3ShareableCapacityStatus](https://ian-flores.github.io/rk8s/reference/V1alpha3ShareableCapacityStatus.md).

- `fully_available_devices`:

  Integer. Required.

- `partially_available_devices`:

  Integer. Required.
