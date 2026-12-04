# V1beta2CounterSet

CounterSet defines a named set of counters that are available to be used
by devices defined in the ResourcePool.

## Details

The counters are not allocatable by themselves, but can be referenced by
devices. When a device is allocated, the portion of counters it uses
will no longer be available for use by other devices.

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta2CounterSet$new(counters = NULL, name = NULL)
    x <- V1beta2CounterSet$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `counters`:

  Named list of
  [V1beta2Counter](https://ian-flores.github.io/rk8s/reference/V1beta2Counter.md).
  Required.

- `name`:

  String. Required.
