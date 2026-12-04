# V1MatchCondition

MatchCondition represents a condition which must by fulfilled for a
request to be sent to a webhook.

## Constructor


    V1MatchCondition$new(expression = NULL, name = NULL)
    x <- V1MatchCondition$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `expression`:

  String. Required.

- `name`:

  String. Required.
