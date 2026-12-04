# EventsV1EventList

EventList is a list of Event objects.

## Constructor


    EventsV1EventList$new(api_version = NULL, items = NULL, kind = NULL,
      metadata = NULL)
    x <- EventsV1EventList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [EventsV1Event](https://ian-flores.github.io/rk8s/reference/EventsV1Event.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
