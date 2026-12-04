# CoreV1EventSeries

EventSeries contain information on series of events, i.e. thing that
was/is happening continuously for some time.

## Constructor


    CoreV1EventSeries$new(count = NULL, last_observed_time = NULL)
    x <- CoreV1EventSeries$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `count`:

  Integer.

- `last_observed_time`:

  [V1MicroTime](https://ian-flores.github.io/rk8s/reference/V1MicroTime.md).
