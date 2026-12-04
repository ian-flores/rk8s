# CoreV1EventList

EventList is a list of events.

## Constructor


    CoreV1EventList$new(api_version = NULL, items = NULL, kind = NULL,
      metadata = NULL)
    x <- CoreV1EventList$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `api_version`:

  String.

- `items`:

  List of
  [CoreV1Event](https://ian-flores.github.io/rk8s/reference/CoreV1Event.md).
  Required.

- `kind`:

  String.

- `metadata`:

  [V1ListMeta](https://ian-flores.github.io/rk8s/reference/V1ListMeta.md).
