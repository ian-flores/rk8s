# V1Time

Time is a wrapper around time.Time which supports correct marshaling to
YAML and JSON. Wrappers are provided for many of the factory methods
that the time package offers.

## Constructor


    V1Time$new(value = NULL)
    x <- V1Time$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `value`:

  The value as sent on the wire (a string, number or list).
