# EventsV1EventSeries

EventSeries contain information on series of events, i.e. thing that
was/is happening continuously for some time. How often to update the
EventSeries is up to the event reporters. The default event reporter in
"k8s.io/client-go/tools/events/event_broadcaster.go" shows how this
struct is updated on heartbeats and can guide customized reporter
implementations.

## Constructor


    EventsV1EventSeries$new(count = NULL, last_observed_time = NULL)
    x <- EventsV1EventSeries$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `count`:

  Integer. Required.

- `last_observed_time`:

  [V1MicroTime](https://ian-flores.github.io/rk8s/reference/V1MicroTime.md).
  Required.
