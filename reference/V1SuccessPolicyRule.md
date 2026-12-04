# V1SuccessPolicyRule

SuccessPolicyRule describes rule for declaring a Job as succeeded. Each
rule must have at least one of the "succeededIndexes" or
"succeededCount" specified.

## Details

Added in Kubernetes 1.30; clusters on older releases don't serve it.

## Constructor


    V1SuccessPolicyRule$new(succeeded_count = NULL,
      succeeded_indexes = NULL)
    x <- V1SuccessPolicyRule$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `succeeded_count`:

  Integer.

- `succeeded_indexes`:

  String.
