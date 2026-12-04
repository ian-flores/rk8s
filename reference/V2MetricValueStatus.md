# V2MetricValueStatus

MetricValueStatus holds the current value for a metric

## Constructor


    V2MetricValueStatus$new(average_utilization = NULL,
      average_value = NULL, value = NULL)
    x <- V2MetricValueStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `average_utilization`:

  Integer.

- `average_value`:

  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).

- `value`:

  [Quantity](https://ian-flores.github.io/rk8s/reference/Quantity.md).
