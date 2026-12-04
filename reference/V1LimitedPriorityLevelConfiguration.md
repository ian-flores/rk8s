# V1LimitedPriorityLevelConfiguration

LimitedPriorityLevelConfiguration specifies how to handle requests that
are subject to limits. It addresses two issues: - How are requests for
this priority level limited? - What should be done with requests that
exceed the limit?

## Details

Added in Kubernetes 1.29; clusters on older releases don't serve it.

## Constructor


    V1LimitedPriorityLevelConfiguration$new(borrowing_limit_percent = NULL,
      lendable_percent = NULL, limit_response = NULL,
      nominal_concurrency_shares = NULL)
    x <- V1LimitedPriorityLevelConfiguration$from_list(list(...))
    x$to_list()

See
[rk8s_models](https://ian-flores.github.io/rk8s/reference/rk8s_models.md)
for how model classes work.

## Fields

- `borrowing_limit_percent`:

  Integer.

- `lendable_percent`:

  Integer.

- `limit_response`:

  [V1LimitResponse](https://ian-flores.github.io/rk8s/reference/V1LimitResponse.md).
  Required.

- `nominal_concurrency_shares`:

  Integer.
