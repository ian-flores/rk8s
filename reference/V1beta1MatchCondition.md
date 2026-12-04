# V1beta1MatchCondition

MatchCondition represents a condition which must be fulfilled for a
request to be sent to a webhook.

## Details

Added in Kubernetes 1.28; clusters on older releases don't serve it.

## Constructor


    V1beta1MatchCondition$new(expression = NULL, name = NULL)
    x <- V1beta1MatchCondition$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `expression`:

  String. Required.

- `name`:

  String. Required.
