# V2MetricTarget

MetricTarget defines the target value, average value, or average
utilization of a specific metric

## Constructor


    V2MetricTarget$new(average_utilization = NULL, average_value = NULL,
      type = NULL, value = NULL)
    x <- V2MetricTarget$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `average_utilization`:

  Integer.

- `average_value`:

  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `type`:

  String. Required.

- `value`:

  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).
