# V1JSON

JSON represents any valid JSON value. These types are supported: bool,
int64, float64, string, interface{}, mapstringinterface{} and nil.

## Constructor


    V1JSON$new(value = NULL)
    x <- V1JSON$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `value`:

  The value as sent on the wire (a string, number or list).
