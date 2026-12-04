# EventsV1Event

Event is a report of an event somewhere in the cluster. It generally
denotes some state change in the system. Events have a limited retention
time and triggers and messages may evolve with time. Event consumers
should not rely on the timing of an event with a given Reason reflecting
a consistent underlying trigger, or the continued existence of events
with that Reason. Events should be treated as informative, best-effort,
supplemental data.

## Constructor


    EventsV1Event$new(action = NULL, api_version = NULL,
      deprecated_count = NULL, deprecated_first_timestamp = NULL,
      deprecated_last_timestamp = NULL, deprecated_source = NULL,
      event_time = NULL, kind = NULL, metadata = NULL, note = NULL,
      reason = NULL, regarding = NULL, related = NULL,
      reporting_controller = NULL, reporting_instance = NULL, series = NULL,
      type = NULL)
    x <- EventsV1Event$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `action`:

  String.

- `api_version`:

  String.

- `deprecated_count`:

  Integer.

- `deprecated_first_timestamp`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `deprecated_last_timestamp`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `deprecated_source`:

  [V1EventSource](https://ian-flores.github.io/rk8s/reference/V1EventSource.md).

- `event_time`:

  [V1MicroTime](https://ian-flores.github.io/rk8s/reference/V1MicroTime.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).

- `note`:

  String.

- `reason`:

  String.

- `regarding`:

  [V1ObjectReference](https://ian-flores.github.io/rk8s/reference/V1ObjectReference.md).

- `related`:

  [V1ObjectReference](https://ian-flores.github.io/rk8s/reference/V1ObjectReference.md).

- `reporting_controller`:

  String.

- `reporting_instance`:

  String.

- `series`:

  [EventsV1EventSeries](https://ian-flores.github.io/rk8s/reference/EventsV1EventSeries.md).

- `type`:

  String.
