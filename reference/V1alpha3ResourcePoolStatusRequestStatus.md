# V1alpha3ResourcePoolStatusRequestStatus

ResourcePoolStatusRequestStatus contains the calculated pool status
information.

## Details

Added in Kubernetes 1.36; clusters on older releases don't serve it.

## Constructor


    V1alpha3ResourcePoolStatusRequestStatus$new(conditions = NULL,
      pool_count = NULL, pools = NULL)
    x <- V1alpha3ResourcePoolStatusRequestStatus$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `conditions`:

  List of
  [V1Condition](https://ian-flores.github.io/rk8s/reference/V1Condition.md).

- `pool_count`:

  Integer. Required.

- `pools`:

  List of
  [V1alpha3PoolStatus](https://ian-flores.github.io/rk8s/reference/V1alpha3PoolStatus.md).
