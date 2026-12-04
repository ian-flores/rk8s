# V1SuccessPolicy

SuccessPolicy describes when a Job can be declared as succeeded based on
the success of some indexes.

## Details

Added in Kubernetes 1.30; clusters on older releases don't serve it.

## Constructor


    V1SuccessPolicy$new(rules = NULL)
    x <- V1SuccessPolicy$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `rules`:

  List of
  [V1SuccessPolicyRule](https://ian-flores.github.io/rk8s/reference/V1SuccessPolicyRule.md).
  Required.
