# V1beta1DeviceCounterConsumption

DeviceCounterConsumption defines a set of counters that a device will
consume from a CounterSet.

## Details

Added in Kubernetes 1.33; clusters on older releases don't serve it.

## Constructor


    V1beta1DeviceCounterConsumption$new(compatibility_groups = NULL,
      counter_set = NULL, counters = NULL)
    x <- V1beta1DeviceCounterConsumption$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `compatibility_groups`:

  List of strings.

- `counter_set`:

  String. Required.

- `counters`:

  Named list of
  [V1beta1Counter](https://ian-flores.github.io/rk8s/reference/V1beta1Counter.md).
  Required.
