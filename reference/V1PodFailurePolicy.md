# V1PodFailurePolicy

PodFailurePolicy describes how failed pods influence the backoffLimit.

## Constructor


    V1PodFailurePolicy$new(rules = NULL)
    x <- V1PodFailurePolicy$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `rules`:

  List of
  [V1PodFailurePolicyRule](https://ian-flores.github.io/rk8s/reference/V1PodFailurePolicyRule.md).
  Required.
