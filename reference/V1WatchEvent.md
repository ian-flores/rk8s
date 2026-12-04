# V1WatchEvent

Event represents a single event to a watched resource.

## Constructor


    V1WatchEvent$new(object = NULL, type = NULL)
    x <- V1WatchEvent$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `object`:

  [RawExtension](https://ian-flores.github.io/rk8s/reference/RawExtension.md).
  Required.

- `type`:

  String. Required.
