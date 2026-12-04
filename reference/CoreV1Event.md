# CoreV1Event

Event is a report of an event somewhere in the cluster. Events have a
limited retention time and triggers and messages may evolve with time.
Event consumers should not rely on the timing of an event with a given
Reason reflecting a consistent underlying trigger, or the continued
existence of events with that Reason. Events should be treated as
informative, best-effort, supplemental data.

## Constructor


    CoreV1Event$new(action = NULL, api_version = NULL, count = NULL,
      event_time = NULL, first_timestamp = NULL, involved_object = NULL,
      kind = NULL, last_timestamp = NULL, message = NULL, metadata = NULL,
      reason = NULL, related = NULL, reporting_component = NULL,
      reporting_instance = NULL, series = NULL, source = NULL, type = NULL)
    x <- CoreV1Event$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `action`:

  String.

- `api_version`:

  String.

- `count`:

  Integer.

- `event_time`:

  [V1MicroTime](https://ian-flores.github.io/rk8s/reference/V1MicroTime.md).

- `first_timestamp`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `involved_object`:

  [V1ObjectReference](https://ian-flores.github.io/rk8s/reference/V1ObjectReference.md).
  Required.

- `kind`:

  String.

- `last_timestamp`:

  [V1Time](https://ian-flores.github.io/rk8s/reference/V1Time.md).

- `message`:

  String.

- `metadata`:

  [V1ObjectMeta](https://ian-flores.github.io/rk8s/reference/V1ObjectMeta.md).
  Required.

- `reason`:

  String.

- `related`:

  [V1ObjectReference](https://ian-flores.github.io/rk8s/reference/V1ObjectReference.md).

- `reporting_component`:

  String.

- `reporting_instance`:

  String.

- `series`:

  [CoreV1EventSeries](https://ian-flores.github.io/rk8s/reference/CoreV1EventSeries.md).

- `source`:

  [V1EventSource](https://ian-flores.github.io/rk8s/reference/V1EventSource.md).

- `type`:

  String.
